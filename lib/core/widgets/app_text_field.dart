import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'app_asset_icon.dart';

class AppTextField extends StatelessWidget {
  final String hint;
  final String? prefixAsset;
  final String? suffixAsset;
  final IconData? suffixIcon;
  final bool obscure;
  final bool readOnly;
  final int maxLines;
  final TextEditingController? controller;
  final VoidCallback? onTap;
  final Widget? suffix;

  const AppTextField({
    super.key,
    required this.hint,
    this.prefixAsset,
    this.suffixAsset,
    this.suffixIcon,
    this.obscure = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.controller,
    this.onTap,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.r14),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        readOnly: readOnly,
        maxLines: maxLines,
        onTap: onTap,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: AppTextStyles.bodyMuted,
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s14,
          ),
          border: InputBorder.none,
          prefixIcon: prefixAsset == null
              ? null
              : Padding(
                  padding: EdgeInsets.all(AppSpacing.s12),
                  child: AppAssetIcon(
                    asset: prefixAsset,
                    fallback: Icons.circle,
                    size: 20,
                  ),
                ),
          suffixIcon:
              suffix ??
              (suffixAsset == null && suffixIcon == null
                  ? null
                  : Padding(
                      padding: EdgeInsets.all(AppSpacing.s12),
                      child: AppAssetIcon(
                        asset: suffixAsset,
                        fallback: suffixIcon ?? Icons.circle,
                        size: 20,
                      ),
                    )),
        ),
      ),
    );
  }
}

