import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';

/// Large animated microphone button for voice recording.
///
/// Features: pulsing glow animation while recording, concentric ring
/// visual feedback, and color transitions between idle/recording states.
class AnimatedMicButton extends StatefulWidget {
  final bool isRecording;
  final VoidCallback onPressed;
  final double size;

  const AnimatedMicButton({
    super.key,
    required this.isRecording,
    required this.onPressed,
    this.size = 72,
  });

  @override
  State<AnimatedMicButton> createState() => _AnimatedMicButtonState();
}

class _AnimatedMicButtonState extends State<AnimatedMicButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(covariant AnimatedMicButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRecording && !_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    } else if (!widget.isRecording && _pulseController.isAnimating) {
      _pulseController.stop();
      _pulseController.reset();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      child: AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) {
          final scale =
              widget.isRecording ? _pulseAnimation.value : 1.0;

          return Transform.scale(
            scale: scale,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer glow ring (visible when recording)
                if (widget.isRecording)
                  Container(
                    width: widget.size + 24,
                    height: widget.size + 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.coral.withValues(alpha: 0.15),
                    ),
                  ),
                // Middle ring
                if (widget.isRecording)
                  Container(
                    width: widget.size + 12,
                    height: widget.size + 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.coral.withValues(alpha: 0.25),
                    ),
                  ),
                // Main button
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: widget.isRecording
                          ? [AppColors.coral, AppColors.error]
                          : [AppColors.primary, AppColors.primaryDark],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: (widget.isRecording
                                ? AppColors.coral
                                : AppColors.primary)
                            .withValues(alpha: 0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(
                    widget.isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                    color: Colors.white,
                    size: widget.size * 0.4,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
