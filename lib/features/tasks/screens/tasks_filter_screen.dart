import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_scale.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/page_app_bar.dart';

class TasksFilterScreen extends StatelessWidget {
  const TasksFilterScreen({super.key});
  static const String routeName = '/tasks-filter';

  Widget _chip(String label, {bool selected = false}) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s6,
      ),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.r12),
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.border,
        ),
        boxShadow: AppShadows.soft,
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: AppScale.sp(11),
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : AppColors.textPrimary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageAppBar(title: l.tasks),
              SizedBox(height: AppSpacing.s16),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.s12,
                  vertical: AppSpacing.s6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.r14),
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppShadows.soft,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(l.search, style: AppTextStyles.bodyMuted),
                    ),
                    const Icon(Icons.search, color: AppColors.textMuted),
                  ],
                ),
              ),
              SizedBox(height: AppSpacing.s16),
              Container(
                padding: EdgeInsets.all(AppSpacing.s16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.r16),
                  boxShadow: AppShadows.soft,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.results, style: AppTextStyles.bodyMuted),
                    SizedBox(height: AppSpacing.s12),
                    Wrap(
                      spacing: AppSpacing.s8,
                      runSpacing: AppSpacing.s8,
                      children: [
                        _chip(l.all, selected: true),
                        _chip(l.work),
                        _chip(l.home),
                        _chip(l.personal),
                      ],
                    ),
                    SizedBox(height: AppSpacing.s12),
                    Wrap(
                      spacing: AppSpacing.s8,
                      runSpacing: AppSpacing.s8,
                      children: [
                        _chip(l.all, selected: true),
                        _chip(l.inProgress),
                        _chip(l.missed),
                        _chip(l.done),
                      ],
                    ),
                    SizedBox(height: AppSpacing.s16),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.s12,
                        vertical: AppSpacing.s10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadii.r14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: AppScale.r(18),
                            color: AppColors.textMuted,
                          ),
                          SizedBox(width: AppSpacing.s8),
                          Text(
                            "30 June, 2022   10:00 pm",
                            style: AppTextStyles.bodyMuted,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: AppSpacing.s16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadii.r14),
                          ),
                        ),
                        onPressed: () => Navigator.maybePop(context),
                        child: Text(
                          l.filter,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
