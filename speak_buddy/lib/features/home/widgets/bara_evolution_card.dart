import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/models/user_profile.dart';
import '../../../shared/widgets/bara_avatar.dart';

/// Card showing Bara's current evolution state and progress to the next tier.
class BaraEvolutionCard extends StatelessWidget {
  final BaraEvolution evolution;
  final int streakDays;

  const BaraEvolutionCard({
    super.key,
    required this.evolution,
    required this.streakDays,
  });

  BaraEvolution? get _nextEvolution {
    final values = BaraEvolution.values;
    final idx = values.indexOf(evolution);
    return idx < values.length - 1 ? values[idx + 1] : null;
  }

  @override
  Widget build(BuildContext context) {
    final next = _nextEvolution;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.surfaceTonal,
            AppColors.surfaceVariant,
          ],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.cardRadiusLarge),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          BaraAvatar(
            size: 72,
            evolution: evolution,
            showEvolutionBadge: true,
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bara evolution',
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.textTertiary,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  evolution.label,
                  style: AppTypography.headlineMedium,
                ),
                if (next != null) ...[
                  const SizedBox(height: 8),
                  _EvolutionProgress(
                    currentDays: streakDays,
                    targetDays: next.requiredDays,
                    nextLabel: next.label,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EvolutionProgress extends StatelessWidget {
  final int currentDays;
  final int targetDays;
  final String nextLabel;

  const _EvolutionProgress({
    required this.currentDays,
    required this.targetDays,
    required this.nextLabel,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (currentDays / targetDays).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$currentDays / $targetDays days',
              style: AppTypography.bodySmall,
            ),
            Text(
              '→ $nextLabel',
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: AppColors.divider,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
          ),
        ),
      ],
    );
  }
}
