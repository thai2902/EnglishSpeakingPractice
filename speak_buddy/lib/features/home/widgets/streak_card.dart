import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../shared/widgets/xp_progress_bar.dart';

/// Streak card showing fire icon, current streak, daily XP goal, and progress.
class StreakCard extends StatelessWidget {
  final int streakDays;
  final int dailyGoalXp;
  final int currentXp;
  final int totalXp;
  final int level;

  const StreakCard({
    super.key,
    required this.streakDays,
    required this.dailyGoalXp,
    required this.currentXp,
    required this.totalXp,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Streak fire icon
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.streakFire.withValues(alpha: 0.15),
                      AppColors.xpGold.withValues(alpha: 0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(LucideIcons.flame, size: 24, color: AppColors.streakFire),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Current streak',
                          style: AppTypography.labelMedium,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$streakDays days',
                          style: AppTypography.streakCount,
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Daily speaking goal · $dailyGoalXp XP',
                      style: AppTypography.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          XpProgressBar(
            currentXp: currentXp,
            totalXp: totalXp,
            level: level,
          ),
        ],
      ),
    );
  }
}
