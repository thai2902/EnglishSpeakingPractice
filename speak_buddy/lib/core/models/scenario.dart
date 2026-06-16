import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Difficulty level for roleplay scenarios.
enum ScenarioDifficulty { beginner, intermediate, advanced }

/// A roleplay scenario for structured conversation practice.
class Scenario {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final ScenarioDifficulty difficulty;
  final int estimatedMinutes;
  final String systemPrompt;

  const Scenario({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    this.difficulty = ScenarioDifficulty.beginner,
    this.estimatedMinutes = 3,
    this.systemPrompt = '',
  });

  /// Pre-defined MVP scenarios from the spec.
  static const List<Scenario> defaults = [
    Scenario(
      id: 'restaurant',
      name: 'Restaurant',
      description: 'Order food, ask about the menu, and handle the bill.',
      icon: LucideIcons.utensils,
      difficulty: ScenarioDifficulty.beginner,
      estimatedMinutes: 3,
      systemPrompt:
          'You are a friendly waiter at a restaurant. Help the customer order food.',
    ),
    Scenario(
      id: 'airport',
      name: 'Airport',
      description: 'Check in, go through security, and find your gate.',
      icon: LucideIcons.plane,
      difficulty: ScenarioDifficulty.intermediate,
      estimatedMinutes: 5,
    ),
    Scenario(
      id: 'hotel',
      name: 'Hotel',
      description: 'Check in, ask about amenities, and request services.',
      icon: LucideIcons.hotel,
      difficulty: ScenarioDifficulty.beginner,
      estimatedMinutes: 3,
    ),
    Scenario(
      id: 'shopping',
      name: 'Shopping',
      description: 'Browse items, ask for sizes, and negotiate prices.',
      icon: LucideIcons.shoppingBag,
      difficulty: ScenarioDifficulty.beginner,
      estimatedMinutes: 3,
    ),
    Scenario(
      id: 'job_interview',
      name: 'Job Interview',
      description:
          'Answer common interview questions and discuss your experience.',
      icon: LucideIcons.briefcase,
      difficulty: ScenarioDifficulty.advanced,
      estimatedMinutes: 5,
    ),
    Scenario(
      id: 'daily_conversation',
      name: 'Daily Conversation',
      description: 'Casual chat about everyday topics with a friend.',
      icon: LucideIcons.messageCircle,
      difficulty: ScenarioDifficulty.beginner,
      estimatedMinutes: 3,
    ),
  ];
}
