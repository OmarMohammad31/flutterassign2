import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PasswordValidationItem extends StatelessWidget {
  final String label;
  final bool isValid;

  const PasswordValidationItem({
    super.key,
    required this.label,
    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check_circle : Icons.cancel,
          size: 20,
          color: isValid ? AppColors.successText : AppColors.errorText,
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isValid ? AppColors.successText : AppColors.errorText,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}