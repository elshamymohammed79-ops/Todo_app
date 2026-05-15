import 'dart:math' as math;
import 'package:flutter/material.dart';

class AppScale {
  static const double baseWidth = 360;
  static const double baseHeight = 800;

  static double _scaleW = 1;
  static double _scaleH = 1;
  static double _scaleText = 1;

  static void init(BuildContext context) {
    final size = MediaQuery.of(context).size;
    if (size.width == 0 || size.height == 0) {
      _scaleW = 1;
      _scaleH = 1;
      _scaleText = 1;
      return;
    }
    _scaleW = size.width / baseWidth;
    _scaleH = size.height / baseHeight;
    final minScale = math.min(_scaleW, _scaleH);
    _scaleText = minScale.clamp(0.85, 1.2).toDouble();
  }

  static double w(double value) => value * _scaleW;
  static double h(double value) => value * _scaleH;
  static double r(double value) => value * math.min(_scaleW, _scaleH);
  static double sp(double value) => value * _scaleText;
}
