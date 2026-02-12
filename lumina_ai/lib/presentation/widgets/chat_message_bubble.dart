import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../screens/chat/chat_screen.dart';

class ChatMessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool useMinimalStyle;
  final bool showFeedbackIcons;

  const ChatMessageBubble({
    super.key,
    required this.message,
    this.useMinimalStyle = false,
    this.showFeedbackIcons = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    if (useMinimalStyle) {
      return _buildMinimalBubble(context);
    }
    return _buildDefaultBubble(context, isDarkMode);
  }

  Widget _buildMinimalBubble(BuildContext context) {
    final bg = message.isUser ? AppColors.chatBubbleUser : AppColors.chatBubbleAi;
    final textColor = AppColors.chatTextPrimary;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!message.isUser) const SizedBox(width: 0),
          Flexible(
            child: Column(
              crossAxisAlignment:
                  message.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(
                      fontSize: 15,
                      color: textColor,
                      height: 1.4,
                    ),
                  ),
                ),
                if (showFeedbackIcons) ...[
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _feedbackIcon(Icons.thumb_up_outlined),
                      const SizedBox(width: 16),
                      _feedbackIcon(Icons.thumb_down_outlined),
                      const SizedBox(width: 16),
                      _feedbackIcon(Icons.volume_up_outlined),
                      const SizedBox(width: 16),
                      _feedbackIcon(Icons.refresh_rounded),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (message.isUser) const SizedBox(width: 0),
        ],
      ),
    );
  }

  Widget _feedbackIcon(IconData icon) {
    return Icon(
      icon,
      size: 18,
      color: AppColors.chatTextSecondary,
    );
  }

  Widget _buildDefaultBubble(BuildContext context, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: isDarkMode
                    ? AppColors.darkGradient
                    : AppColors.lightGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.auto_awesome,
                size: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: message.isUser
                    ? AppColors.userMessageBg
                    : (isDarkMode
                        ? AppColors.aiMessageBg
                        : AppColors.lightCard),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      fontSize: 16,
                      color: message.isUser
                          ? Colors.white
                          : (isDarkMode
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatTime(message.timestamp),
                    style: TextStyle(
                      fontSize: 12,
                      color: message.isUser
                          ? Colors.white70
                          : (isDarkMode
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (message.isUser) ...[
            const SizedBox(width: 8),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person,
                size: 18,
                color: Colors.white,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
