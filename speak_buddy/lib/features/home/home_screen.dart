import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_typography.dart';
import '../../core/models/user_profile.dart';
import '../../core/models/daily_mission.dart';
import 'widgets/greeting_header.dart';
import 'widgets/bara_evolution_card.dart';
import 'widgets/streak_card.dart';
import 'widgets/quick_actions.dart';
import 'widgets/daily_missions.dart';
import 'widgets/continue_conversation.dart';

/// Home screen — the first thing users see.
///
/// Matches the leftmost mockup screen: greeting, Bara card, streak,
/// quick actions, daily missions, and continue conversation CTA.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final missions = DailyMission.sampleMissions();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenHorizontal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.lg),
              const GreetingHeader(userName: 'Andy'),
              const SizedBox(height: AppSpacing.xxl),
              const BaraEvolutionCard(
                evolution: BaraEvolution.scarf,
                streakDays: 7,
              ),
              const SizedBox(height: AppSpacing.lg),
              const StreakCard(
                streakDays: 7,
                dailyGoalXp: 21,
                currentXp: 21,
                totalXp: 100,
                level: 5,
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text('Quick actions', style: AppTypography.headlineSmall),
              const SizedBox(height: AppSpacing.md),
              const QuickActions(),
              const SizedBox(height: AppSpacing.xxl),
              Text('Daily Missions', style: AppTypography.headlineSmall),
              const SizedBox(height: AppSpacing.md),
              DailyMissions(missions: missions),
              const SizedBox(height: AppSpacing.xxl),
              const ContinueConversation(),
              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
    );
  }
}
