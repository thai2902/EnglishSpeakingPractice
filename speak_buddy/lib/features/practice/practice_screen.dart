import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../app/router/app_router.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_typography.dart';
import '../../shared/widgets/bara_avatar.dart';
import '../../core/models/user_profile.dart';

/// Practice screen — the hub for starting conversations.
///
/// Shows Bara with a welcome message, conversation options,
/// and links to Free Talk, Roleplay, and Shadowing modes.
class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Practice'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
        ),
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.xxl),
            // Bara illustration
            const BaraAvatar(size: 120, evolution: BaraEvolution.scarf),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Riso-inked conversations,\nhand-drawn subtitles!',
              style: AppTypography.headlineMedium.copyWith(
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Choose how you want to practice today',
              style: AppTypography.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Practice options
            _PracticeOption(
              icon: LucideIcons.messageCircle,
              title: 'Free Talk',
              subtitle: 'Chat about anything with Bara',
              color: AppColors.accent,
              onTap: () => context.push(AppRoutes.conversation),
            ),
            const SizedBox(height: AppSpacing.md),
            _PracticeOption(
              icon: LucideIcons.drama,
              title: 'Scenario Roleplay',
              subtitle: 'Practice real-life situations',
              color: AppColors.coral,
              onTap: () => context.push(AppRoutes.roleplay),
            ),
            const SizedBox(height: AppSpacing.md),
            _PracticeOption(
              icon: LucideIcons.volume2,
              title: 'Shadowing Practice',
              subtitle: 'Listen, repeat, and compare',
              color: AppColors.primary,
              onTap: () => context.push(AppRoutes.conversation),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Recent conversations section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recent conversations',
                    style: AppTypography.headlineSmall),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'See all',
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            _RecentConversationCard(
              title: 'Daily Conversation',
              duration: '3 min',
              date: 'Today',
              score: 82,
            ),
            const SizedBox(height: AppSpacing.sm),
            _RecentConversationCard(
              title: 'Restaurant Roleplay',
              duration: '5 min',
              date: 'Yesterday',
              score: 75,
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}

class _PracticeOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _PracticeOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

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
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Icon(icon, size: 26, color: color),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.labelLarge),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTypography.bodySmall),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: AppColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentConversationCard extends StatelessWidget {
  final String title;
  final String duration;
  final String date;
  final int score;

  const _RecentConversationCard({
    required this.title,
    required this.duration,
    required this.date,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.labelMedium),
                const SizedBox(height: 2),
                Text('$date · $duration', style: AppTypography.bodySmall),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.scoreColor(score.toDouble())
                  .withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$score',
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.scoreColor(score.toDouble()),
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
