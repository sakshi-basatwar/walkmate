import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/models/mission.dart';

/// A single mission card — shows progress bar, XP badge, completion tick.
///
/// [onTap] is called when the user taps the card (e.g. to view details or
/// trigger a manual session start prompt).
class MissionCard extends StatelessWidget {
  final Mission mission;
  final VoidCallback? onTap;

  const MissionCard({
    super.key,
    required this.mission,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final m = mission;
    final done = m.isCompleted;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColor.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: done
                ? AppColor.primary.withOpacity(0.45)
                : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Top row ───────────────────────────────────────────────────
              Row(
                children: [
                  // Badge emoji + background
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: done
                          ? AppColor.primaryLight
                          : AppColor.background,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        m.badgeEmoji,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Title + period pill
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                m.title,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: done
                                      ? AppColor.muted
                                      : AppColor.navy,
                                  decoration: done
                                      ? TextDecoration.none
                                      : null,
                                ),
                              ),
                            ),
                            _PeriodPill(period: m.period),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          m.description,
                          style: const TextStyle(
                              fontSize: 12, color: AppColor.muted),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // ── Progress bar ──────────────────────────────────────────────
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: m.progressFraction,
                        backgroundColor: AppColor.background,
                        color: done ? AppColor.primary : AppColor.primary,
                        minHeight: 7,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _progressLabel(m),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: done ? AppColor.primary : AppColor.navy,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // ── Bottom row: XP reward + status ────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // XP chip
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColor.goldLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('⭐',
                            style: TextStyle(fontSize: 12)),
                        const SizedBox(width: 4),
                        Text(
                          '+${m.xpReward} XP',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColor.navy,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Status badge
                  if (done)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColor.primaryLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.check_circle_rounded,
                              color: AppColor.primary, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'Done',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColor.primary,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Text(
                      _remainingLabel(m),
                      style: const TextStyle(
                          fontSize: 12, color: AppColor.muted),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _progressLabel(Mission m) {
    switch (m.type) {
      case MissionType.walkMinutes:
        return '${m.currentValue}/${m.targetValue} min';
      case MissionType.stepCount:
        return '${_fmt(m.currentValue)}/${_fmt(m.targetValue)}';
      case MissionType.morningWalk:
        return m.isCompleted ? 'Done' : '0/1';
      case MissionType.daysThisWeek:
        return '${m.currentValue}/${m.targetValue} days';
    }
  }

  String _remainingLabel(Mission m) {
    final rem = m.targetValue - m.currentValue;
    if (rem <= 0) return '';
    switch (m.type) {
      case MissionType.walkMinutes:
        return '$rem min left';
      case MissionType.stepCount:
        return '${_fmt(rem)} steps left';
      case MissionType.morningWalk:
        return 'Start a morning walk';
      case MissionType.daysThisWeek:
        return '$rem more day${rem == 1 ? '' : 's'}';
    }
  }

  String _fmt(int n) {
    if (n >= 1000) {
      final k = n / 1000;
      return '${k.toStringAsFixed(k == k.truncate() ? 0 : 1)}k';
    }
    return '$n';
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class _PeriodPill extends StatelessWidget {
  final MissionPeriod period;
  const _PeriodPill({required this.period});

  @override
  Widget build(BuildContext context) {
    final isDaily = period == MissionPeriod.daily;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isDaily
            ? AppColor.accentLight
            : AppColor.primaryLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isDaily ? 'Daily' : 'Weekly',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: isDaily ? AppColor.accent : AppColor.primary,
        ),
      ),
    );
  }
}
