import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../app/theme/app_colors.dart';
import '../../core/models/user_profile.dart';

/// Bara mascot avatar widget with evolution state support.
///
/// Displays the mascot image with optional evolution badge overlay
/// and animated glow for milestone achievements.
class BaraAvatar extends StatelessWidget {
  final double size;
  final BaraEvolution evolution;
  final bool showEvolutionBadge;
  final bool animate;

  const BaraAvatar({
    super.key,
    this.size = 64,
    this.evolution = BaraEvolution.base,
    this.showEvolutionBadge = false,
    this.animate = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _evolutionColor.withValues(alpha: 0.2),
                _evolutionColor.withValues(alpha: 0.05),
              ],
            ),
            border: Border.all(
              color: _evolutionColor.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: ClipOval(
            child: Padding(
              padding: EdgeInsets.all(size * 0.1),
              child: Image.asset(
                'assets/images/bara/mascot.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.pets_rounded,
                  size: size * 0.5,
                  color: AppColors.baraBody,
                ),
              ),
            ),
          ),
        ),
        if (showEvolutionBadge && evolution != BaraEvolution.base)
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _evolutionColor,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surface, width: 2),
              ),
              child: Icon(
                _evolutionIcon,
                size: size * 0.2,
                color: AppColors.surface,
              ),
            ),
          ),
      ],
    );
  }

  Color get _evolutionColor {
    switch (evolution) {
      case BaraEvolution.base:
        return AppColors.baraHoodie;
      case BaraEvolution.scarf:
        return AppColors.coral;
      case BaraEvolution.hat:
        return AppColors.accent;
      case BaraEvolution.golden:
        return AppColors.xpGold;
    }
  }

  IconData get _evolutionIcon {
    switch (evolution) {
      case BaraEvolution.base:
        return LucideIcons.pawPrint;
      case BaraEvolution.scarf:
        return LucideIcons.shirt;
      case BaraEvolution.hat:
        return LucideIcons.graduationCap;
      case BaraEvolution.golden:
        return LucideIcons.crown;
    }
  }
}
