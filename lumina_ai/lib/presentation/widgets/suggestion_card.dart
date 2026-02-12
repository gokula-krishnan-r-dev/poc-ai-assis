import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// A card for quick-start prompts. Supports two layouts:
/// - [Feature style]: [icon], [title], [subtitle] in a compact 2x2 grid cell.
/// - [Simple style]: single [text] with arrow (backward compatible).
class SuggestionCard extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  /// Optional: icon for feature-style card (e.g. Icons.schedule).
  final IconData? icon;

  /// Optional: short title (e.g. "Synthesize Data").
  final String? title;

  /// Optional: one-line description (e.g. "Turn my meeting notes into 5 key bullet points.").
  final String? subtitle;

  const SuggestionCard({
    super.key,
    required this.text,
    required this.onTap,
    this.icon,
    this.title,
    this.subtitle,
  });

  bool get _isFeatureStyle =>
      icon != null && title != null && title!.isNotEmpty && subtitle != null;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDarkMode
                  ? Colors.white.withOpacity(0.08)
                  : Colors.black.withOpacity(0.06),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: _isFeatureStyle ? _buildFeatureContent(theme, isDarkMode) : _buildSimpleContent(theme),
        ),
      ),
    );
  }

  Widget _buildFeatureContent(ThemeData theme, bool isDarkMode) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: (isDarkMode ? AppColors.darkPrimaryStart : AppColors.accent).withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon!,
            size: 24,
            color: isDarkMode ? AppColors.darkPrimaryStart : AppColors.accent,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          title!,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDarkMode ? AppColors.darkTextPrimary : AppColors.lightTextPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle!,
          style: theme.textTheme.bodySmall?.copyWith(
            color: isDarkMode ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            height: 1.35,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildSimpleContent(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppColors.accent,
        ),
      ],
    );
  }
}
