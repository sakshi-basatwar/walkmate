import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/models/mission.dart';

/// Full-screen celebration dialog shown when a mission is completed.
///
/// Usage:
/// ```dart
/// await CompletionOverlay.show(context, mission);
/// ```
class CompletionOverlay extends StatefulWidget {
  final Mission mission;
  const CompletionOverlay({super.key, required this.mission});

  /// Show the overlay and wait for the user to dismiss it.
  static Future<void> show(BuildContext context, Mission mission) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.55),
      builder: (_) => CompletionOverlay(mission: mission),
    );
  }

  @override
  State<CompletionOverlay> createState() => _CompletionOverlayState();
}

class _CompletionOverlayState extends State<CompletionOverlay>
    with SingleTickerProviderStateMixin {
  late final ConfettiController _confetti;
  late final AnimationController _scaleCtrl;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    _confetti = ConfettiController(duration: const Duration(seconds: 3))
      ..play();

    _scaleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _scaleAnim = CurvedAnimation(
      parent: _scaleCtrl,
      curve: Curves.elasticOut,
    );
    _scaleCtrl.forward();
  }

  @override
  void dispose() {
    _confetti.dispose();
    _scaleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.mission;

    return Stack(
      children: [
        // ── Confetti burst ────────────────────────────────────────────────
        Align(
          alignment: Alignment.topCenter,
          child: ConfettiWidget(
            confettiController: _confetti,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            numberOfParticles: 40,
            gravity: 0.3,
            colors: const [
              AppColor.primary,
              AppColor.accent,
              AppColor.gold,
              Color(0xFF7B61FF),
              Colors.white,
            ],
          ),
        ),

        // ── Card ──────────────────────────────────────────────────────────
        Center(
          child: ScaleTransition(
            scale: _scaleAnim,
            child: Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              backgroundColor: AppColor.card,
              insetPadding: const EdgeInsets.symmetric(horizontal: 32),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Badge emoji
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColor.goldLight,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: AppColor.gold.withOpacity(0.4), width: 3),
                      ),
                      child: Center(
                        child: Text(
                          m.badgeEmoji,
                          style: const TextStyle(fontSize: 38),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      'Mission Complete!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColor.navy,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Text(
                      m.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColor.primary,
                      ),
                    ),
                    const SizedBox(height: 6),

                    Text(
                      m.description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 13, color: AppColor.muted),
                    ),
                    const SizedBox(height: 20),

                    // XP chip
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColor.goldLight,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                            color: AppColor.gold.withOpacity(0.5), width: 1.5),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('⭐',
                              style: TextStyle(fontSize: 18)),
                          const SizedBox(width: 6),
                          Text(
                            '+${m.xpReward} XP',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColor.navy,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Awesome!'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
