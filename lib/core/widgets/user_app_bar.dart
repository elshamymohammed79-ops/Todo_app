import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/localization/app_localizations.dart';
import '../theme/app_assets.dart';
import '../theme/app_theme.dart';
import '../../data/stores/user_store.dart';

class UserAppBar extends StatefulWidget {
  final String? title;
  final bool showBack;
  final VoidCallback? onBack;
  final bool showMenu;
  final Widget? trailing;
  final VoidCallback? onAvatarTap;

  const UserAppBar({
    super.key,
    this.title,
    this.showBack = false,
    this.onBack,
    this.showMenu = false,
    this.trailing,
    this.onAvatarTap,
  });

  @override
  State<UserAppBar> createState() => _UserAppBarState();
}

class _UserAppBarState extends State<UserAppBar> {
  @override
  void initState() {
    super.initState();
    UserStore.instance.ensureLoaded();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            InkWell(
              onTap: widget.onAvatarTap,
              borderRadius: BorderRadius.circular(AppRadii.r20),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 2),
                  boxShadow: AppShadows.soft,
                ),
                child: CircleAvatar(
                  radius: AppSpacing.s22,
                  backgroundImage: const AssetImage(AppAssets.flag),
                  backgroundColor: Colors.transparent,
                ),
              ),
            ).animate().fadeIn(duration: 600.ms).scale(),
            SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.hello, style: AppTextStyles.bodyMuted)
                      .animate()
                      .fadeIn(delay: 200.ms)
                      .slideX(begin: -0.2, end: 0),
                  AnimatedBuilder(
                    animation: Listenable.merge([
                      UserStore.instance.name,
                      UserStore.instance.loading,
                    ]),
                    builder: (context, _) {
                      final value = UserStore.instance.name.value;
                      final loading = UserStore.instance.loading.value;
                      final text = loading && (value == null || value.isEmpty)
                          ? l.loading
                          : (value ?? l.user);
                      return Text(text, style: AppTextStyles.titleSm);
                    },
                  ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.2, end: 0),
                ],
              ),
            ),
            _buildTrailing(context),
          ],
        ),
        if (widget.title != null) ...[
          SizedBox(height: AppSpacing.s12),
          Text(widget.title!, style: AppTextStyles.titleSm),
        ],
      ],
    );
  }

  Widget _buildTrailing(BuildContext context) {
    if (widget.trailing != null) {
      return widget.trailing!;
    }
    if (widget.showBack) {
      return _iconButton(
        context,
        icon: Icons.arrow_back_ios_new,
        onTap: widget.onBack ?? () => Navigator.maybePop(context),
      );
    }
    if (widget.showMenu) {
      return _iconButton(
        context,
        icon: Icons.menu,
        onTap: () => Scaffold.of(context).openDrawer(),
      );
    }
    return SizedBox(width: AppSpacing.s32, height: AppSpacing.s32);
  }

  Widget _iconButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.r10),
      child: Container(
        width: AppSpacing.s32,
        height: AppSpacing.s32,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.r10),
          boxShadow: AppShadows.soft,
        ),
        child: Icon(icon, size: AppSpacing.s16, color: AppColors.textPrimary),
      ),
    );
  }
}
