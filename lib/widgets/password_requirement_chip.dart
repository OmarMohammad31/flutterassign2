import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PasswordRequirementChip extends StatelessWidget {
  final String label;
  final bool isValid;

  const PasswordRequirementChip({
    super.key,
    required this.label,
    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isValid ? AppColors.successBackground : AppColors.errorBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.cancel,
            size: 20,
            color: isValid ? AppColors.successText : AppColors.errorText,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isValid ? AppColors.successText : AppColors.errorText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}