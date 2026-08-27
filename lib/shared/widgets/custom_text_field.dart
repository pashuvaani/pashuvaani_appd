import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final String? label;
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.label,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: AppStyles.bodyText.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
        ],
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          maxLines: maxLines,
          onChanged: onChanged,
          style: AppStyles.bodyText,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppStyles.subtext,
            prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: AppColors.secondaryText, size: 20) : null,
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: AppColors.cardWhite,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: AppStyles.inputBorderRadius,
              borderSide: const BorderSide(color: AppColors.borderDivider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppStyles.inputBorderRadius,
              borderSide: const BorderSide(color: AppColors.borderDivider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppStyles.inputBorderRadius,
              borderSide: const BorderSide(color: AppColors.primaryDeepGreen, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
