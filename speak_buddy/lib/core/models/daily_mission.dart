import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// A daily mission / challenge for user engagement.
class DailyMission {
  final String id;
  final String title;
  final IconData icon;
  final int target;
  final int progress;
  final int xpReward;

  const DailyMission({
    required this.id,
    required this.title,
    required this.icon,
    required this.target,
    this.progress = 0,
    this.xpReward = 10,
  });

  bool get isCompleted => progress >= target;
  double get progressPercent =>
      target > 0 ? (progress / target).clamp(0.0, 1.0) : 0.0;

  DailyMission copyWith({int? progress}) {
    return DailyMission(
      id: id,
      title: title,
      icon: icon,
      target: target,
      progress: progress ?? this.progress,
      xpReward: xpReward,
    );
  }

  /// Sample daily missions from the spec.
  static List<DailyMission> sampleMissions() {
    return const [
      DailyMission(
        id: 'speak_3min',
        title: 'Speak for 3 minutes',
        icon: LucideIcons.mic,
        target: 3,
        xpReward: 10,
      ),
      DailyMission(
        id: 'past_tense',
        title: 'Use 5 past tense verbs',
        icon: LucideIcons.pencil,
        target: 5,
        xpReward: 15,
      ),
      DailyMission(
        id: 'new_words',
        title: 'Learn 3 new words',
        icon: LucideIcons.bookOpen,
        target: 3,
        xpReward: 10,
      ),
    ];
  }
}
