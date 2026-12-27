import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// A lightweight record of one completed walk session.
class ActivityEntry {
  /// ISO-8601 date string of the day this walk was done, e.g. "2025-07-01".
  final String date;

  /// "morning" or "evening".
  final String timeOfDay;

  /// Walk type: "casual", "brisk", "power", "incline".
  final String walkType;

  /// Approximate session duration in minutes (from the controller).
  final int minutes;

  /// Steps from the controller.
  final int steps;

  const ActivityEntry({
    required this.date,
    required this.timeOfDay,
    required this.walkType,
    required this.minutes,
    required this.steps,
  });

  Map<String, dynamic> toJson() => {
        'date': date,
        'timeOfDay': timeOfDay,
        'walkType': walkType,
        'minutes': minutes,
        'steps': steps,
      };

  factory ActivityEntry.fromJson(Map<String, dynamic> j) => ActivityEntry(
        date: j['date'] as String,
        timeOfDay: j['timeOfDay'] as String,
        walkType: j['walkType'] as String,
        minutes: (j['minutes'] as num).toInt(),
        steps: (j['steps'] as num).toInt(),
      );
}

/// Thin static helper — append an entry and read back today's entries.
///
/// All walk screens call [ActivityLog.record] when the user finishes
/// (or navigates away from) a session.  The [MissionProvider] calls
/// [ActivityLog.todayEntries] and [ActivityLog.thisWeekEntries] to
/// compute mission progress.
class ActivityLog {
  static const _prefKey = 'activity_log';

  /// Append one session to persistent storage.
  static Future<void> record(ActivityEntry entry) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefKey) ?? '[]';
    final list = (jsonDecode(raw) as List)
        .cast<Map<String, dynamic>>()
        .map(ActivityEntry.fromJson)
        .toList();
    list.add(entry);
    await prefs.setString(_prefKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  /// All entries ever stored.
  static Future<List<ActivityEntry>> all() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefKey) ?? '[]';
    try {
      return (jsonDecode(raw) as List)
          .cast<Map<String, dynamic>>()
          .map(ActivityEntry.fromJson)
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// Entries whose [date] matches today (local time).
  static Future<List<ActivityEntry>> todayEntries() async {
    final today = _dateStr(DateTime.now());
    return (await all()).where((e) => e.date == today).toList();
  }

  /// Entries in the current ISO week (Mon–Sun).
  static Future<List<ActivityEntry>> thisWeekEntries() async {
    final now = DateTime.now();
    // Monday of the current week
    final monday = now.subtract(Duration(days: now.weekday - 1));
    final mondayDate = _dateStr(
        DateTime(monday.year, monday.month, monday.day));
    final all_ = await all();
    return all_.where((e) => e.date.compareTo(mondayDate) >= 0).toList();
  }

  static String _dateStr(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// Convenience: today's date string.
  static String todayString() => _dateStr(DateTime.now());

  /// Remove all entries — used in tests.
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefKey);
  }
}
