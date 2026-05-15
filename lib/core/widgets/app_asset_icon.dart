import 'package:flutter/material.dart';
import '../theme/app_scale.dart';

class AppAssetIcon extends StatelessWidget {
  final String? asset;
  final IconData fallback;
  final double size;
  final Color? color;

  const AppAssetIcon({
    super.key,
    required this.fallback,
    this.asset,
    this.size = 20,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final scaled = AppScale.r(size);
    if (asset == null || asset!.isEmpty) {
      return Icon(fallback, size: scaled, color: color);
    }

    return Image.asset(
      asset!,
      width: scaled,
      height: scaled,
      color: color,
      errorBuilder: (context, error, stackTrace) {
        return Icon(fallback, size: scaled, color: color);
      },
    );
  }
}

