import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/models/scenario.dart';

/// Card widget for a roleplay scenario in the grid.
///
/// Shows emoji icon, name, difficulty badge, and estimated duration.
class ScenarioCard extends StatelessWidget {
  final Scenario scenario;
  final VoidCallback onTap;

  const ScenarioCard({
    super.key,
    required this.scenario,
    required this.onTap,
  });

  Color get _difficultyColor {
    switch (scenario.difficulty) {
      case ScenarioDifficulty.beginner:
        return AppColors.success;
      case ScenarioDifficulty.intermediate:
        return AppColors.warning;
      case ScenarioDifficulty.advanced:
        return AppColors.coral;
    }
  }

  String get _difficultyLabel {
    switch (scenario.difficulty) {
      case ScenarioDifficulty.beginner:
        return 'Beginner';
      case ScenarioDifficulty.intermediate:
        return 'Intermediate';
      case ScenarioDifficulty.advanced:
        return 'Advanced';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Scenario icon
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: _difficultyColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                scenario.icon,
                size: 26,
                color: _difficultyColor,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            // Name
            Text(
              scenario.name,
              style: AppTypography.labelLarge,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.xs),
            // Difficulty badge + duration
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: _difficultyColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    _difficultyLabel,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: _difficultyColor,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  LucideIcons.clock,
                  size: 12,
                  color: AppColors.textTertiary,
                ),
                const SizedBox(width: 2),
                Text(
                  '${scenario.estimatedMinutes}m',
                  style: AppTypography.bodySmall.copyWith(fontSize: 11),
                ),
              ],
            ),
            const Spacer(),
            // Description
            Text(
              scenario.description,
              style: AppTypography.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
