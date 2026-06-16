import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/router/app_router.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_typography.dart';
import '../../core/models/scenario.dart';
import 'widgets/scenario_card.dart';

/// Roleplay scenario selection screen.
///
/// Displays a grid of scenario cards (Restaurant, Airport, Hotel, etc.)
/// with illustrations, difficulty, and estimated duration.
class RoleplayScreen extends StatelessWidget {
  const RoleplayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text('Roleplay'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Pick a scenario',
              style: AppTypography.headlineLarge,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Practice real-life English conversations',
              style: AppTypography.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.xxl),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: AppSpacing.md,
                  crossAxisSpacing: AppSpacing.md,
                  childAspectRatio: 0.85,
                ),
                itemCount: Scenario.defaults.length,
                itemBuilder: (context, index) {
                  final scenario = Scenario.defaults[index];
                  return ScenarioCard(
                    scenario: scenario,
                    onTap: () => context.push(
                      '${AppRoutes.conversation}?scenarioId=${scenario.id}',
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
