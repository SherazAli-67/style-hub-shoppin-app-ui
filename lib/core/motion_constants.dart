import 'package:flutter/animation.dart';

class MotionConstants {
  static const Duration micro = Duration(milliseconds: 200);
  static const Duration standard = Duration(milliseconds: 300);
  static const Duration entrance = Duration(milliseconds: 450);
  static const Duration welcomeEntrance = Duration(milliseconds: 750);
  static const Duration homeEntrance = Duration(milliseconds: 700);
  static const Duration route = Duration(milliseconds: 350);

  static const Curve uiCurve = Curves.easeOutCubic;
  static const Curve bounceCurve = Curves.easeOutBack;

  static const double pressScale = 0.96;
  static const Offset entranceSlideOffset = Offset(0, 0.06);
  static const Offset routeSlideOffset = Offset(0, 0.03);
}
