import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../screens/owner_dashboard_screen.dart';
import '../screens/owner_landing_screen.dart';
import '../widgets/owner_responsive.dart';

class OwnerStickyBottomNav extends StatelessWidget {
  const OwnerStickyBottomNav({
    super.key,
    required this.selectedIndex,
  });

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final itemColor = const Color(0xFF7D7F87);
    final active = const Color(0xFFA67AEB);
    final navHeight = OwnerResponsive.navHeight(context);
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(OwnerResponsive.gutter(context), 8.h,
            OwnerResponsive.gutter(context), 6.h),
        child: Container(
          key: const Key('owner_sticky_nav'),
          height: navHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            gradient: const LinearGradient(
              colors: <Color>[Color(0xFF161A22), Color(0xFF2A243D)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            border: Border.all(color: Colors.white10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavIcon(
                icon: Icons.home_outlined,
                selected: selectedIndex == 0,
                color: selectedIndex == 0 ? active : itemColor,
                onTap: () => context.go(OwnerLandingScreen.routeName),
              ),
              _NavIcon(
                icon: Icons.search,
                selected: selectedIndex == 1,
                color: selectedIndex == 1 ? active : itemColor,
                onTap: () => context.go(OwnerDashboardScreen.routeName),
              ),
              _NavIcon(
                icon: Icons.confirmation_num_outlined,
                selected: selectedIndex == 2,
                color: selectedIndex == 2 ? active : itemColor,
                onTap: () => context.go(OwnerDashboardScreen.routeName),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({
    required this.icon,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: SizedBox(
        width: 56.w,
        height: 56.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (selected)
              Container(
                width: 34.w,
                height: 3.h,
                margin: EdgeInsets.only(bottom: 8.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFA67AEB),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              )
            else
              SizedBox(height: 11.h),
            Icon(icon, color: color, size: 24.sp.clamp(18, 24)),
          ],
        ),
      ),
    );
  }
}
