import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_scale.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final Color background;
  final Color textColor;

  const StatusChip({
    super.key,
    required this.label,
    required this.background,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s10,
        vertical: AppSpacing.s6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadii.r12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: AppScale.sp(11),
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}

