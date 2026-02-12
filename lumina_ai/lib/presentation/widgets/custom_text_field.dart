import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final int maxLines;
  final int? maxLength;
  final Function(String)? onChanged;
  /// When true, uses dark filled style (e.g. login screen).
  final bool filledDark;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.maxLines = 1,
    this.maxLength,
    this.onChanged,
    this.filledDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final useDark = filledDark;
    final labelColor = useDark ? Colors.white : null;
    final hintColor = useDark ? AppColors.loginHint : null;
    final prefixIconColor = useDark ? AppColors.loginBodyText : null;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(55),
      borderSide: const BorderSide(color: AppColors.borderColor, width: 1.5),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: labelColor,
              ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          maxLines: maxLines,
          maxLength: maxLength,
          validator: validator,
          onChanged: onChanged,
          style: useDark ? const TextStyle(color: Colors.white) : null,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: hintColor),
            prefixIcon: prefixIcon != null
                ? Icon(
                    prefixIcon,
                    color: prefixIconColor,
                    size: 22,
                  )
                : null,
            suffixIcon: suffixIcon,
            counterText: '',
            filled: useDark,
            fillColor: useDark ? Colors.transparent : null,
            border: useDark ? border : null,
            enabledBorder: useDark ? border : null,
            focusedBorder: useDark ? border.copyWith(borderSide: const BorderSide(color: AppColors.borderColor, width: 1.5)) : null,
            errorBorder: useDark ? border.copyWith(borderSide: const BorderSide(color: AppColors.error)) : null,
          ),
        ),
      ],
    );
  }
}
