import 'dart:convert';

/// Which metric a mission tracks.
enum MissionType {
  walkMinutes,   // minutes spent on a walk session
  stepCount,     // steps in a session
  morningWalk,   // completed any morning walk today
  daysThisWeek,  // completed walks on N distinct days this week
}

/// Whether a mission resets daily or weekly.
enum MissionPeriod { daily, weekly }

/// A single mission definition + its live progress snapshot.
///
/// Instances are immutable value objects; the [MissionProvider] creates
/// updated copies via [copyWith] rather than mutating fields directly.
class Mission {
  final String id;
  final String title;
  final String description;
  final MissionType type;
  final MissionPeriod period;
  final int targetValue;   // e.g. 10 (minutes), 5000 (steps), 3 (days)
  final int currentValue;  // live progress
  final int xpReward;
  final String badgeEmoji; // shown in celebration dialog
  final bool xpAwarded;    // true once XP has been given this period

  const Mission({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.period,
    required this.targetValue,
    this.currentValue = 0,
    required this.xpReward,
    required this.badgeEmoji,
    this.xpAwarded = false,
  });

  bool get isCompleted => currentValue >= targetValue;

  double get progressFraction =>
      targetValue == 0 ? 0 : (currentValue / targetValue).clamp(0.0, 1.0);

  Mission copyWith({
    int? currentValue,
    bool? xpAwarded,
  }) {
    return Mission(
      id: id,
      title: title,
      description: description,
      type: type,
      period: period,
      targetValue: targetValue,
      currentValue: currentValue ?? this.currentValue,
      xpReward: xpReward,
      badgeEmoji: badgeEmoji,
      xpAwarded: xpAwarded ?? this.xpAwarded,
    );
  }

  // ── Serialisation ──────────────────────────────────────────────────────────
  Map<String, dynamic> toJson() => {
        'id': id,
        'currentValue': currentValue,
        'xpAwarded': xpAwarded,
      };

  /// Applies saved [json] fields onto this definition template.
  Mission withSavedState(Map<String, dynamic> json) => copyWith(
        currentValue: (json['currentValue'] as int?) ?? 0,
        xpAwarded: (json['xpAwarded'] as bool?) ?? false,
      );

  static Mission fromSavedJson(Mission template, String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return template.withSavedState(map);
    } catch (_) {
      return template;
    }
  }
}
