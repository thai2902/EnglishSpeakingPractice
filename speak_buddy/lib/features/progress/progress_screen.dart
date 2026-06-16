import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_typography.dart';

/// Progress / Analytics screen showing speaking trends and achievements.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Progress')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.lg),

            // Weekly activity heatmap
            _WeeklyHeatmap(),
            const SizedBox(height: AppSpacing.xxl),

            // Speaking time chart
            Text('Speaking time', style: AppTypography.headlineSmall),
            const SizedBox(height: AppSpacing.md),
            _SpeakingTimeChart(),
            const SizedBox(height: AppSpacing.xxl),

            // Stats grid
            Text('Stats overview', style: AppTypography.headlineSmall),
            const SizedBox(height: AppSpacing.md),
            _StatsGrid(),
            const SizedBox(height: AppSpacing.xxl),

            // Achievements
            Text('Achievements', style: AppTypography.headlineSmall),
            const SizedBox(height: AppSpacing.md),
            _AchievementsRow(),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}

class _WeeklyHeatmap extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    // Mock activity levels: 0=none, 1=light, 2=moderate, 3=heavy
    final activity = [3, 2, 1, 3, 2, 0, 1];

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
          Text('This week', style: AppTypography.labelMedium),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (i) {
              final level = activity[i];
              return Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: level == 0
                          ? AppColors.surfaceVariant
                          : AppColors.primary
                              .withValues(alpha: 0.2 + (level * 0.25)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: level > 0
                        ? Center(
                            child: Text(
                              '${level * 5}m',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: level >= 2
                                    ? Colors.white
                                    : AppColors.primary,
                              ),
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    days[i],
                    style: AppTypography.bodySmall.copyWith(fontSize: 10),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _SpeakingTimeChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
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
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 20,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      labels[value.toInt()],
                      style: AppTypography.bodySmall.copyWith(fontSize: 10),
                    ),
                  );
                },
                reservedSize: 22,
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          borderData: FlBorderData(show: false),
          gridData: FlGridData(show: false),
          barGroups: [
            _bar(0, 15),
            _bar(1, 10),
            _bar(2, 5),
            _bar(3, 18),
            _bar(4, 12),
            _bar(5, 0),
            _bar(6, 7),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _bar(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: y > 0 ? AppColors.primary : AppColors.surfaceVariant,
          width: 20,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
        ),
      ],
    );
  }
}

class _StatsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AppSpacing.md,
      crossAxisSpacing: AppSpacing.md,
      childAspectRatio: 1.6,
      children: const [
        _StatCard(
          icon: Icons.timer_rounded,
          value: '4.2h',
          label: 'Total speaking',
          color: AppColors.primary,
        ),
        _StatCard(
          icon: Icons.text_fields_rounded,
          value: '2,847',
          label: 'Words spoken',
          color: AppColors.accent,
        ),
        _StatCard(
          icon: Icons.straighten_rounded,
          value: '8.5',
          label: 'Avg sentence',
          color: AppColors.coral,
        ),
        _StatCard(
          icon: Icons.more_horiz_rounded,
          value: '12',
          label: 'Filler words',
          color: AppColors.warning,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: AppSpacing.sm),
          Text(value, style: AppTypography.labelLarge),
          Text(label, style: AppTypography.bodySmall),
        ],
      ),
    );
  }
}

class _AchievementsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final achievements = <(IconData, String, bool)>[
      (LucideIcons.target, 'First Chat', true),
      (LucideIcons.flame, '7-Day Streak', true),
      (LucideIcons.book, '50 Words', true),
      (LucideIcons.trophy, 'Fluency Pro', false),
      (LucideIcons.star, 'Perfect Score', false),
    ];

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: achievements.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
        itemBuilder: (context, index) {
          final (icon, label, unlocked) = achievements[index];
          return Container(
            width: 80,
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: unlocked
                  ? AppColors.xpGold.withValues(alpha: 0.08)
                  : AppColors.surfaceVariant.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(14),
              border: unlocked
                  ? Border.all(
                      color: AppColors.xpGold.withValues(alpha: 0.3),
                    )
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 28,
                  color: unlocked ? AppColors.xpGold : Colors.grey,
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: AppTypography.bodySmall.copyWith(
                    fontSize: 10,
                    color: unlocked
                        ? AppColors.textPrimary
                        : AppColors.textTertiary,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
