import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/models/daily_mission.dart';

/// Daily missions checklist widget.
class DailyMissions extends StatelessWidget {
  final List<DailyMission> missions;

  const DailyMissions({super.key, required this.missions});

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
        children: missions.asMap().entries.map((entry) {
          final index = entry.key;
          final mission = entry.value;
          return Column(
            children: [
              _MissionRow(mission: mission),
              if (index < missions.length - 1)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.sm,
                  ),
                  child: Divider(
                    color: AppColors.divider.withValues(alpha: 0.5),
                    height: 1,
                  ),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _MissionRow extends StatelessWidget {
  final DailyMission mission;
  const _MissionRow({required this.mission});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          // Checkbox indicator
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: mission.isCompleted
                  ? AppColors.success.withValues(alpha: 0.15)
                  : AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: mission.isCompleted
                    ? AppColors.success
                    : AppColors.divider,
                width: 1.5,
              ),
            ),
            child: mission.isCompleted
                ? const Icon(Icons.check_rounded,
                    size: 18, color: AppColors.success)
                : null,
          ),
          const SizedBox(width: AppSpacing.md),
          // Emoji
          Text(mission.iconEmoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: AppSpacing.sm),
          // Title
          Expanded(
            child: Text(
              mission.title,
              style: AppTypography.bodyLarge.copyWith(
                decoration: mission.isCompleted
                    ? TextDecoration.lineThrough
                    : null,
                color: mission.isCompleted
                    ? AppColors.textTertiary
                    : AppColors.textPrimary,
              ),
            ),
          ),
          // XP reward
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.xpGold.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '+${mission.xpReward} XP',
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.xpGold,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
