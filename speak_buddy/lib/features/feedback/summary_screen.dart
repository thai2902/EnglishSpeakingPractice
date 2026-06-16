import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_typography.dart';
import '../../core/models/speaking_feedback.dart';
import '../../core/models/user_profile.dart';
import '../../shared/widgets/bara_avatar.dart';

/// Conversation summary / feedback screen shown after a practice session.
///
/// Displays pronunciation scores, radar chart, Bara evolution progress,
/// weekly analytics, strengths, improvements, and next challenge.
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final feedback = SpeakingFeedback.sample();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text('Conversation Summary'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.lg),

            // Overall score + radar chart
            _ScoreSection(feedback: feedback),
            const SizedBox(height: AppSpacing.xxl),

            // Detailed scores
            _DetailedScores(feedback: feedback),
            const SizedBox(height: AppSpacing.xxl),

            // Bara Evolution progress
            _BaraEvolutionSection(),
            const SizedBox(height: AppSpacing.xxl),

            // Strengths
            _FeedbackSection(
              icon: LucideIcons.bicepsFlexed,
              title: 'Strengths',
              items: feedback.strengths,
              color: AppColors.success,
            ),
            const SizedBox(height: AppSpacing.lg),

            // Improvements
            _FeedbackSection(
              icon: LucideIcons.target,
              title: 'Areas to improve',
              items: feedback.improvements,
              color: AppColors.coral,
            ),
            const SizedBox(height: AppSpacing.lg),

            // Grammar corrections
            if (feedback.corrections.isNotEmpty) ...[
              _CorrectionsSection(corrections: feedback.corrections),
              const SizedBox(height: AppSpacing.lg),
            ],

            // Next challenge
            if (feedback.nextChallenge != null) ...[
              _NextChallengeCard(challenge: feedback.nextChallenge!),
              const SizedBox(height: AppSpacing.xxl),
            ],

            // Practice Again button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Practice Again'),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}

class _ScoreSection extends StatelessWidget {
  final SpeakingFeedback feedback;
  const _ScoreSection({required this.feedback});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadiusLarge),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Overall score circle
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CircularProgressIndicator(
                    value: feedback.overallScore / 100,
                    strokeWidth: 8,
                    backgroundColor: AppColors.surfaceVariant,
                    valueColor: AlwaysStoppedAnimation(
                      AppColors.scoreColor(feedback.overallScore),
                    ),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      feedback.overallScore.toStringAsFixed(1),
                      style: AppTypography.scoreDisplay,
                    ),
                    Text('Overall', style: AppTypography.bodySmall),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          // Mini score radar (simplified as row of scores)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _MiniScore(label: 'Fluency', value: feedback.fluencyScore),
              _MiniScore(label: 'Grammar', value: feedback.grammarScore),
              _MiniScore(label: 'Vocab', value: feedback.vocabularyScore),
              _MiniScore(label: 'Clarity', value: feedback.clarity),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniScore extends StatelessWidget {
  final String label;
  final double value;
  const _MiniScore({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value.toStringAsFixed(1),
          style: AppTypography.labelLarge.copyWith(
            color: AppColors.scoreColor(value),
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: AppTypography.bodySmall),
      ],
    );
  }
}

class _DetailedScores extends StatelessWidget {
  final SpeakingFeedback feedback;
  const _DetailedScores({required this.feedback});

  @override
  Widget build(BuildContext context) {
    final scores = [
      ('Intonation', feedback.intonation),
      ('Stress', feedback.stress),
      ('Speed', feedback.speed),
      ('WPM', feedback.wordsPerMinute.toDouble()),
      ('Fillers', feedback.fillerWordCount.toDouble()),
    ];

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: scores.map((s) {
        return Container(
          width: (MediaQuery.of(context).size.width -
                  AppSpacing.screenHorizontal * 2 -
                  AppSpacing.sm * 2) /
              3,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: AppColors.surfaceVariant.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Text(
                s.$1 == 'WPM'
                    ? '${s.$2.toInt()}'
                    : s.$1 == 'Fillers'
                        ? '${s.$2.toInt()}'
                        : s.$2.toStringAsFixed(1),
                style: AppTypography.labelLarge.copyWith(
                  color: s.$1 == 'Fillers'
                      ? (s.$2 > 5 ? AppColors.error : AppColors.success)
                      : AppColors.textPrimary,
                ),
              ),
              Text(s.$1, style: AppTypography.bodySmall),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _BaraEvolutionSection extends StatelessWidget {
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
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Bara Evolution', style: AppTypography.headlineSmall),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: BaraEvolution.values.map((evo) {
              final isAchieved = evo.requiredDays <= 7; // Mock: 7 day streak
              return Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isAchieved
                          ? AppColors.xpGold.withValues(alpha: 0.12)
                          : AppColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(16),
                      border: isAchieved
                          ? Border.all(
                              color: AppColors.xpGold.withValues(alpha: 0.3),
                            )
                          : null,
                    ),
                    child: Center(
                      child: BaraAvatar(
                        size: 40,
                        evolution: evo,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${evo.requiredDays} Days',
                    style: AppTypography.bodySmall.copyWith(
                      color: isAchieved
                          ? AppColors.primary
                          : AppColors.textTertiary,
                      fontWeight:
                          isAchieved ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                  Text(
                    evo.label,
                    style: AppTypography.bodySmall.copyWith(fontSize: 10),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _FeedbackSection extends StatelessWidget {
  final IconData? icon;
  final String title;
  final List<String> items;
  final Color color;

  const _FeedbackSection({
    this.icon,
    required this.title,
    required this.items,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 24, color: color),
              const SizedBox(width: AppSpacing.sm),
            ],
            Text(title, style: AppTypography.headlineSmall),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(top: 6, right: 12),
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Text(item, style: AppTypography.bodyLarge),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}

class _CorrectionsSection extends StatelessWidget {
  final List<GrammarCorrection> corrections;
  const _CorrectionsSection({required this.corrections});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(LucideIcons.pencil, size: 24, color: AppColors.primary),
            const SizedBox(width: AppSpacing.sm),
            Text('Grammar corrections', style: AppTypography.headlineSmall),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        ...corrections.map((c) => Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceTonal,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.close_rounded,
                          size: 16, color: AppColors.error),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          c.original,
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.error,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.check_rounded,
                          size: 16, color: AppColors.success),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          c.corrected,
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.success,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    c.explanation,
                    style: AppTypography.bodySmall,
                  ),
                ],
              ),
            )),
      ],
    );
  }
}

class _NextChallengeCard extends StatelessWidget {
  final String challenge;
  const _NextChallengeCard({required this.challenge});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accent.withValues(alpha: 0.15),
            AppColors.accentLight.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.rocket, size: 28, color: AppColors.accentDark),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Next Challenge',
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.accentDark,
                    )),
                const SizedBox(height: 2),
                Text(challenge, style: AppTypography.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
