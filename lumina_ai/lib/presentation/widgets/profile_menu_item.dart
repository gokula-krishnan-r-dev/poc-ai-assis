import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Widget? trailing;
  final Color? iconColor;
  /// When true, uses login screen colors (loginSurface, loginAccent, loginBodyText).
  final bool useLoginTheme;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailing,
    this.iconColor,
    this.useLoginTheme = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark && !useLoginTheme;
    final bg = useLoginTheme ? AppColors.loginSurface : (isDarkMode ? AppColors.darkCard : AppColors.lightCard);
    final iconBg = useLoginTheme
        ? (iconColor ?? AppColors.loginAccent).withValues(alpha: 0.2)
        : (iconColor ?? AppColors.accent).withOpacity(0.1);
    final iconFg = iconColor ?? (useLoginTheme ? AppColors.loginAccent : AppColors.accent);
    final textColor = useLoginTheme ? AppColors.loginBodyText : null;
    final arrowColor = useLoginTheme ? AppColors.loginBodyText : (isDarkMode ? AppColors.darkTextSecondary : AppColors.lightTextSecondary);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
            border: useLoginTheme ? Border.all(color: AppColors.borderColor, width: 1) : null,
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconFg, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                ),
              ),
              trailing ??
                  Icon(Icons.arrow_forward_ios, size: 16, color: arrowColor),
            ],
          ),
        ),
      ),
    );
  }
}
