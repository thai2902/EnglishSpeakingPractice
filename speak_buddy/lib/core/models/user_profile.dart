/// Bara evolution stages based on streak milestones.
enum BaraEvolution {
  base('Bara', 0),
  scarf('Scarf Bara', 7),
  hat('Hat Bara', 30),
  golden('Golden Bara', 100);

  const BaraEvolution(this.label, this.requiredDays);
  final String label;
  final int requiredDays;
}

/// AI coaching modes that control how Bara corrects the user.
enum AiMode {
  gentle('Gentle', 'Correct after conversation'),
  teacher('Teacher', 'Correct every mistake'),
  nativeFriend('Native Friend', 'Only fix important errors');

  const AiMode(this.label, this.description);
  final String label;
  final String description;
}

/// User profile containing all persistent user data.
class UserProfile {
  final String name;
  final int level;
  final int xp;
  final int totalXp;
  final int streakDays;
  final int dailySpeakingGoalMinutes;
  final double todaySpeakingMinutes;
  final BaraEvolution baraEvolution;
  final AiMode preferredMode;
  final String preferredAccent;
  final int totalSessions;
  final int totalMinutes;
  final int totalWordsSpoken;

  const UserProfile({
    this.name = 'User',
    this.level = 1,
    this.xp = 0,
    this.totalXp = 100,
    this.streakDays = 0,
    this.dailySpeakingGoalMinutes = 5,
    this.todaySpeakingMinutes = 0,
    this.baraEvolution = BaraEvolution.base,
    this.preferredMode = AiMode.gentle,
    this.preferredAccent = 'American',
    this.totalSessions = 0,
    this.totalMinutes = 0,
    this.totalWordsSpoken = 0,
  });

  UserProfile copyWith({
    String? name,
    int? level,
    int? xp,
    int? totalXp,
    int? streakDays,
    int? dailySpeakingGoalMinutes,
    double? todaySpeakingMinutes,
    BaraEvolution? baraEvolution,
    AiMode? preferredMode,
    String? preferredAccent,
    int? totalSessions,
    int? totalMinutes,
    int? totalWordsSpoken,
  }) {
    return UserProfile(
      name: name ?? this.name,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      totalXp: totalXp ?? this.totalXp,
      streakDays: streakDays ?? this.streakDays,
      dailySpeakingGoalMinutes:
          dailySpeakingGoalMinutes ?? this.dailySpeakingGoalMinutes,
      todaySpeakingMinutes: todaySpeakingMinutes ?? this.todaySpeakingMinutes,
      baraEvolution: baraEvolution ?? this.baraEvolution,
      preferredMode: preferredMode ?? this.preferredMode,
      preferredAccent: preferredAccent ?? this.preferredAccent,
      totalSessions: totalSessions ?? this.totalSessions,
      totalMinutes: totalMinutes ?? this.totalMinutes,
      totalWordsSpoken: totalWordsSpoken ?? this.totalWordsSpoken,
    );
  }
}
