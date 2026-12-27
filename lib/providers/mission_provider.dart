import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:walkmate/models/activity_log.dart';
import 'package:walkmate/models/mission.dart';
import 'package:walkmate/providers/user_provider.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Canonical mission definitions (templates — no live progress here).
// ─────────────────────────────────────────────────────────────────────────────
const List<Mission> _kMissionTemplates = [
  Mission(
    id: 'daily_10min',
    title: '10-Minute Walk',
    description: 'Complete any walk session of at least 10 minutes today.',
    type: MissionType.walkMinutes,
    period: MissionPeriod.daily,
    targetValue: 10,
    xpReward: 50,
    badgeEmoji: '🥾',
  ),
  Mission(
    id: 'daily_steps',
    title: 'Step Goal',
    description: 'Accumulate 5,000 steps across your walks today.',
    type: MissionType.stepCount,
    period: MissionPeriod.daily,
    targetValue: 5000,
    xpReward: 75,
    badgeEmoji: '👟',
  ),
  Mission(
    id: 'daily_morning',
    title: 'Morning Walker',
    description: 'Complete a morning walk session today.',
    type: MissionType.morningWalk,
    period: MissionPeriod.daily,
    targetValue: 1,
    xpReward: 60,
    badgeEmoji: '🌅',
  ),
  Mission(
    id: 'weekly_3days',
    title: 'Consistent Walker',
    description: 'Walk on 3 different days this week.',
    type: MissionType.daysThisWeek,
    period: MissionPeriod.weekly,
    targetValue: 3,
    xpReward: 150,
    badgeEmoji: '🏆',
  ),
];

// ─────────────────────────────────────────────────────────────────────────────
// MissionProvider
// ─────────────────────────────────────────────────────────────────────────────

/// Manages all mission state: loading, refreshing, tracking progress,
/// awarding XP (once per mission per period).
///
/// Lives in the provider tree above [Tabs].  Call [refresh] from the Missions
/// screen (or any walk completion) to recompute progress from [ActivityLog].
class MissionProvider extends ChangeNotifier {
  MissionProvider({required this.userProvider});

  final UserProvider userProvider;

  List<Mission> _missions = [];
  List<Mission> get missions => List.unmodifiable(_missions);

  List<Mission> get daily =>
      _missions.where((m) => m.period == MissionPeriod.daily).toList();

  List<Mission> get weekly =>
      _missions.where((m) => m.period == MissionPeriod.weekly).toList();

  List<Mission> get completed =>
      _missions.where((m) => m.isCompleted).toList();

  List<Mission> get pending =>
      _missions.where((m) => !m.isCompleted).toList();

  /// True while the first load is still running.
  bool _loading = true;
  bool get loading => _loading;

  // SharedPreferences key for saved progress.
  static const _progressKey = 'mission_progress_v2';
  // Key that records the last daily-reset date.
  static const _lastDailyKey = 'mission_last_daily_date';
  // Key that records the last weekly-reset ISO week number.
  static const _lastWeeklyKey = 'mission_last_weekly_week';

  // ── Public API ─────────────────────────────────────────────────────────────

  /// Load saved progress, reset stale periods, then recompute from activity.
  Future<void> load() async {
    _loading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();

    // 1. Start with templates
    var missions = List<Mission>.from(_kMissionTemplates);

    // 2. Apply any persisted progress
    missions = _applySaved(missions, prefs);

    // 3. Reset daily missions if the date has changed
    missions = await _resetIfStale(missions, prefs);

    // 4. Recompute progress from the activity log
    missions = await _recomputeProgress(missions);

    // 5. Auto-award XP for anything already completed (idempotent)
    missions = await _awardPendingXp(missions, prefs);

    _missions = missions;
    _loading = false;
    notifyListeners();
  }

  /// Call this after any walk session finishes, or when the Missions tab
  /// is opened, to get fresh progress without a full reload.
  Future<void> refresh() async {
    if (_missions.isEmpty) {
      await load();
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    var missions = await _recomputeProgress(_missions);
    missions = await _awardPendingXp(missions, prefs);
    _missions = missions;
    notifyListeners();
  }

  /// Manually mark a mission as started (UI affordance — doesn't complete it).
  /// Returns whether the mission exists and is not already complete.
  bool canStart(String missionId) {
    final m = _find(missionId);
    return m != null && !m.isCompleted;
  }

  // ── Private helpers ────────────────────────────────────────────────────────

  Mission? _find(String id) {
    try {
      return _missions.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  List<Mission> _applySaved(List<Mission> missions, SharedPreferences prefs) {
    final raw = prefs.getString(_progressKey);
    if (raw == null) return missions;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return missions.map((m) {
        final saved = map[m.id];
        if (saved == null) return m;
        return m.withSavedState(saved as Map<String, dynamic>);
      }).toList();
    } catch (_) {
      return missions;
    }
  }

  Future<List<Mission>> _resetIfStale(
      List<Mission> missions, SharedPreferences prefs) async {
    final today = ActivityLog.todayString();
    final lastDaily = prefs.getString(_lastDailyKey) ?? '';
    final thisWeek = _isoWeekKey(DateTime.now());
    final lastWeekly = prefs.getString(_lastWeeklyKey) ?? '';

    bool dailyReset = false;
    bool weeklyReset = false;

    if (lastDaily != today) {
      dailyReset = true;
      await prefs.setString(_lastDailyKey, today);
    }
    if (lastWeekly != thisWeek) {
      weeklyReset = true;
      await prefs.setString(_lastWeeklyKey, thisWeek);
    }

    if (!dailyReset && !weeklyReset) return missions;

    return missions.map((m) {
      if (m.period == MissionPeriod.daily && dailyReset) {
        return m.copyWith(currentValue: 0, xpAwarded: false);
      }
      if (m.period == MissionPeriod.weekly && weeklyReset) {
        return m.copyWith(currentValue: 0, xpAwarded: false);
      }
      return m;
    }).toList();
  }

  Future<List<Mission>> _recomputeProgress(List<Mission> missions) async {
    final todayEntries = await ActivityLog.todayEntries();
    final weekEntries = await ActivityLog.thisWeekEntries();

    // Pre-aggregate today's data
    final todayMinutes =
        todayEntries.fold<int>(0, (s, e) => s + e.minutes);
    final todaySteps =
        todayEntries.fold<int>(0, (s, e) => s + e.steps);
    final hasMorningToday =
        todayEntries.any((e) => e.timeOfDay == 'morning');

    // Distinct walk days this week
    final distinctWeekDays =
        weekEntries.map((e) => e.date).toSet().length;

    return missions.map((m) {
      int value;
      switch (m.type) {
        case MissionType.walkMinutes:
          value = todayMinutes;
        case MissionType.stepCount:
          value = todaySteps;
        case MissionType.morningWalk:
          value = hasMorningToday ? 1 : 0;
        case MissionType.daysThisWeek:
          value = distinctWeekDays;
      }
      // Don't reduce progress if already awarded (protects completed missions
      // when activity entries are trimmed).
      if (m.xpAwarded && value < m.currentValue) value = m.currentValue;
      return m.copyWith(currentValue: value);
    }).toList();
  }

  Future<List<Mission>> _awardPendingXp(
      List<Mission> missions, SharedPreferences prefs) async {
    final updated = <Mission>[];
    for (final m in missions) {
      if (m.isCompleted && !m.xpAwarded) {
        await userProvider.addXp(m.xpReward);
        updated.add(m.copyWith(xpAwarded: true));
      } else {
        updated.add(m);
      }
    }
    // Persist the updated progress map
    await _persist(updated, prefs);
    return updated;
  }

  Future<void> _persist(List<Mission> missions, SharedPreferences prefs) async {
    final map = {for (final m in missions) m.id: m.toJson()};
    await prefs.setString(_progressKey, jsonEncode(map));
  }

  /// "2025-W27" style key — uniquely identifies a calendar week.
  static String _isoWeekKey(DateTime d) {
    // ISO week number: Jan 4 is always in week 1.
    final jan4 = DateTime(d.year, 1, 4);
    final startOfWeek1 = jan4.subtract(Duration(days: jan4.weekday - 1));
    final diff = d.difference(startOfWeek1).inDays;
    final week = (diff / 7).floor() + 1;
    return '${d.year}-W${week.toString().padLeft(2, '0')}';
  }

  // ── Exposed for tests ──────────────────────────────────────────────────────
  @visibleForTesting
  static String isoWeekKey(DateTime d) => _isoWeekKey(d);
}
