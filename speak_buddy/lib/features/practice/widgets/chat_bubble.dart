import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';

/// Chat bubble widget for conversation messages.
///
/// User messages appear on the right (coral tint), Bara messages on the left
/// (surface variant). Hand-drawn style with rounded corners.
class ChatBubble extends StatelessWidget {
  final String text;
  final bool isUser;
  final String? time;

  const ChatBubble({
    super.key,
    required this.text,
    required this.isUser,
    this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: isUser ? 60 : 0,
        right: isUser ? 0 : 60,
        bottom: AppSpacing.md,
      ),
      child: Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Column(
          crossAxisAlignment:
              isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: isUser
                    ? AppColors.coral.withValues(alpha: 0.12)
                    : AppColors.surfaceVariant,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isUser ? 18 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 18),
                ),
                border: Border.all(
                  color: isUser
                      ? AppColors.coral.withValues(alpha: 0.2)
                      : AppColors.divider.withValues(alpha: 0.5),
                  width: 1,
                ),
              ),
              child: Text(
                text,
                style: AppTypography.chatBubble.copyWith(
                  color: isUser ? AppColors.textPrimary : AppColors.textPrimary,
                ),
              ),
            ),
            if (time != null)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4, right: 4),
                child: Text(
                  time!,
                  style: AppTypography.bodySmall.copyWith(fontSize: 11),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
