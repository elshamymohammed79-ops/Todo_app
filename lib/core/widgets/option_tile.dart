import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'app_asset_icon.dart';

class OptionTile extends StatelessWidget {
  final String label;
  final String? iconAsset;
  final IconData fallbackIcon;
  final VoidCallback? onTap;

  const OptionTile({
    super.key,
    required this.label,
    this.iconAsset,
    this.fallbackIcon = Icons.circle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.r14),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s16,
          vertical: AppSpacing.s14,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.r14),
          boxShadow: AppShadows.soft,
        ),
        child: Row(
          children: [
            AppAssetIcon(
              asset: iconAsset,
              fallback: fallbackIcon,
              size: 20,
            ),
            SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Text(label, style: AppTextStyles.body),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

