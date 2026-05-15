import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'status_chip.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final String time;
  final Color background;
  final Widget? leading;
  final StatusChip? status;
  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.time,
    this.background = AppColors.cardGreen,
    this.leading,
    this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: EdgeInsets.all(AppSpacing.s14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadii.r16),
        border: Border.all(color: AppColors.border.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (leading != null) ...[
            leading!,
            SizedBox(width: AppSpacing.s10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.titleSm,
                ),
                SizedBox(height: AppSpacing.s6),
                Text(
                  subtitle,
                  style: AppTextStyles.bodyMuted,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.s8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                date,
                style: AppTextStyles.label,
              ),
              SizedBox(height: AppSpacing.s6),
              Text(
                time,
                style: AppTextStyles.label,
              ),
              if (status != null) ...[
                SizedBox(height: AppSpacing.s8),
                status!,
              ],
            ],
          ),
        ],
      ),
    );

    if (onTap == null) {
      return content;
    }
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.r16),
      child: content,
    );
  }
}

