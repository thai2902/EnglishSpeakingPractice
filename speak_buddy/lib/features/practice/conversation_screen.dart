import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_typography.dart';
import '../../core/models/user_profile.dart';
import '../../core/models/conversation.dart';
import '../../shared/widgets/animated_mic_button.dart';
import 'widgets/chat_bubble.dart';
import 'widgets/ai_mode_selector.dart';

/// Active conversation screen — full screen, no bottom nav.
///
/// Features: chat bubbles, voice controls, speaking timer,
/// AI mode selector, and subtitles.
class ConversationScreen extends StatefulWidget {
  final String? scenarioId;
  const ConversationScreen({super.key, this.scenarioId});

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> {
  AiMode _selectedMode = AiMode.gentle;
  bool _isRecording = false;
  int _elapsedSeconds = 0;
  Timer? _timer;

  final List<_MockMessage> _messages = [
    _MockMessage(
      sender: MessageSender.bara,
      text: 'Hey! 👋 Hello, real-time conversation.',
      time: '0:00',
    ),
    _MockMessage(
      sender: MessageSender.bara,
      text: 'What would you like to talk about today? I\'m all ears! 🐻',
      time: '0:02',
    ),
  ];

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
      if (_isRecording) {
        _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
          setState(() => _elapsedSeconds++);
        });
      } else {
        _timer?.cancel();
        // Simulate user message + Bara response
        _messages.add(_MockMessage(
          sender: MessageSender.user,
          text: 'I\'d love to practice ordering food at a restaurant!',
          time: _formatTime(_elapsedSeconds),
        ));
        Future.delayed(const Duration(milliseconds: 800), () {
          if (mounted) {
            setState(() {
              _messages.add(_MockMessage(
                sender: MessageSender.bara,
                text:
                    'Great choice! 🍽️ Let\'s do it. Imagine you just walked into a cozy Italian restaurant. I\'ll be your waiter. "Welcome! Table for one, or are you expecting someone?"',
                time: _formatTime(_elapsedSeconds + 1),
              ));
            });
          }
        });
      }
    });
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text('Practice'),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // AI Mode selector
          AiModeSelector(
            selectedMode: _selectedMode,
            onModeChanged: (mode) => setState(() => _selectedMode = mode),
          ),
          const SizedBox(height: AppSpacing.sm),

          // Chat messages
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenHorizontal,
                vertical: AppSpacing.sm,
              ),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return ChatBubble(
                  text: msg.text,
                  isUser: msg.sender == MessageSender.user,
                  time: msg.time,
                );
              },
            ),
          ),

          // Speaking timer
          Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Speaking timer  ',
                  style: AppTypography.bodySmall,
                ),
                // Waveform placeholder
                ...List.generate(20, (i) {
                  return Container(
                    width: 3,
                    height: _isRecording ? (8.0 + (i % 5) * 4) : 4,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: _isRecording
                          ? AppColors.coral
                          : AppColors.textTertiary.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  );
                }),
                Text(
                  '  ${_formatTime(_elapsedSeconds)}',
                  style: AppTypography.labelMedium.copyWith(
                    fontFeatures: [const FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),

          // Voice controls
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xxl,
              vertical: AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Skip back
                  _ControlButton(
                    icon: Icons.replay_10_rounded,
                    onTap: () {},
                  ),
                  // Pause/Play
                  _ControlButton(
                    icon: Icons.pause_rounded,
                    size: 48,
                    onTap: () {},
                  ),
                  // Record
                  AnimatedMicButton(
                    isRecording: _isRecording,
                    onPressed: _toggleRecording,
                  ),
                  // Next
                  _ControlButton(
                    icon: Icons.forward_10_rounded,
                    onTap: () {},
                  ),
                  // End & Summary
                  _ControlButton(
                    icon: Icons.check_circle_outline_rounded,
                    color: AppColors.success,
                    onTap: () => context.push('/summary'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color? color;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    this.size = 40,
    this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: (color ?? AppColors.textSecondary).withValues(alpha: 0.08),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: size * 0.55,
          color: color ?? AppColors.textSecondary,
        ),
      ),
    );
  }
}

class _MockMessage {
  final MessageSender sender;
  final String text;
  final String time;

  const _MockMessage({
    required this.sender,
    required this.text,
    required this.time,
  });
}
