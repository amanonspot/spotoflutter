import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OwnerResponsive {
  const OwnerResponsive._();

  static double width(BuildContext context) => MediaQuery.sizeOf(context).width;

  static double height(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  static double gutter(BuildContext context) {
    final w = width(context);
    if (w < 360) return 14.w;
    if (w < 430) return 18.w;
    return 22.w;
  }

  static double navHeight(BuildContext context) {
    final h = height(context);
    if (h < 700) return 58.h;
    if (h < 860) return 64.h;
    return 70.h;
  }

  static double stickyBottomInset(BuildContext context) {
    return navHeight(context) + 22.h;
  }

  static double space(BuildContext context, double base) {
    final h = height(context);
    final ratio = (h / 852).clamp(0.88, 1.16);
    return base * ratio;
  }

  static double text(
    double base, {
    required double min,
    required double max,
  }) {
    return base.sp.clamp(min, max);
  }
}
