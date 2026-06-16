import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_typography.dart';
import '../../core/models/user_profile.dart';
import '../../shared/widgets/bara_avatar.dart';
import '../../shared/widgets/xp_progress_bar.dart';

/// Profile screen showing user info, speaking stats, settings, and accent preferences.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock user data
    const user = UserProfile(
      name: 'Andy',
      level: 5,
      xp: 21,
      totalXp: 100,
      streakDays: 7,
      baraEvolution: BaraEvolution.scarf,
      preferredAccent: 'American',
      totalSessions: 254,
      totalMinutes: 82,
      totalWordsSpoken: 1058,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
        ),
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.lg),

            // Bara Buddy card
            _BaraBuddyCard(user: user),
            const SizedBox(height: AppSpacing.xxl),

            // Speaking stats
            _SpeakingStats(user: user),
            const SizedBox(height: AppSpacing.xxl),

            // Settings section
            Text('Settings', style: AppTypography.headlineSmall),
            const SizedBox(height: AppSpacing.md),
            _SettingsItem(
              icon: Icons.record_voice_over_rounded,
              title: 'Voice preferences',
              subtitle: 'Speed, pitch, and voice type',
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.language_rounded,
              title: 'Accent',
              subtitle: user.preferredAccent,
              trailing: _AccentSelector(selected: user.preferredAccent),
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.tune_rounded,
              title: 'AI Mode',
              subtitle: user.preferredMode.label,
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.notifications_outlined,
              title: 'Reminders',
              subtitle: 'Daily practice notifications',
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.info_outline_rounded,
              title: 'About SpeakBuddy',
              subtitle: 'Version 1.0.0',
              onTap: () {},
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}

class _BaraBuddyCard extends StatelessWidget {
  final UserProfile user;
  const _BaraBuddyCard({required this.user});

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
          BaraAvatar(
            size: 80,
            evolution: user.baraEvolution,
            showEvolutionBadge: true,
          ),
          const SizedBox(height: AppSpacing.md),
          Text('BaraBuddy', style: AppTypography.headlineMedium),
          const SizedBox(height: AppSpacing.xs),
          XpProgressBar(
            currentXp: user.xp,
            totalXp: user.totalXp,
            level: user.level,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatBadge(value: '${user.xp}', label: 'XP'),
              const SizedBox(width: AppSpacing.lg),
              _StatBadge(
                value: '${user.streakDays}',
                label: 'Streak',
                color: AppColors.streakFire,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String value;
  final String label;
  final Color? color;

  const _StatBadge({
    required this.value,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: AppTypography.labelLarge.copyWith(color: c),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTypography.bodySmall.copyWith(color: c),
          ),
        ],
      ),
    );
  }
}

class _SpeakingStats extends StatelessWidget {
  final UserProfile user;
  const _SpeakingStats({required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Speaking', style: AppTypography.headlineSmall),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            _StatTile(
              value: '${user.totalSessions}',
              label: 'Sessions',
              icon: Icons.chat_rounded,
            ),
            const SizedBox(width: AppSpacing.md),
            _StatTile(
              value: '${user.totalMinutes}',
              label: 'Minutes',
              icon: Icons.timer_rounded,
            ),
            const SizedBox(width: AppSpacing.md),
            _StatTile(
              value: '${user.totalWordsSpoken}',
              label: 'Words',
              icon: Icons.text_fields_rounded,
            ),
          ],
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _StatTile({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(height: AppSpacing.sm),
            Text(value, style: AppTypography.labelLarge),
            Text(label, style: AppTypography.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: AppColors.textSecondary),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.labelMedium),
                  Text(subtitle, style: AppTypography.bodySmall),
                ],
              ),
            ),
            if (trailing != null)
              trailing!
            else
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: AppColors.textTertiary,
              ),
          ],
        ),
      ),
    );
  }
}

class _AccentSelector extends StatelessWidget {
  final String selected;
  const _AccentSelector({required this.selected});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: ['US', 'UK', 'AU'].map((label) {
        final isSelected =
            (label == 'US' && selected == 'American') ||
            (label == 'UK' && selected == 'British') ||
            (label == 'AU' && selected == 'Australian');
        return Container(
          margin: const EdgeInsets.only(left: 6),
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.12)
                : AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(8),
            border: isSelected
                ? Border.all(color: AppColors.primary, width: 1.5)
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.primary : AppColors.textPrimary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
