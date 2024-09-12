import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:glassmorphism/glassmorphism.dart';

import 'authentication/app_cubit.dart';
import 'authentication/screens/allscreens.dart';
import 'tabs/tab1.dart';
import 'tabs/tab2.dart';
import 'tabs/tab3.dart';
import 'tabs/tab4.dart';
import 'utils/theme.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'authentication/app_cubit.dart';
import 'authentication/screens/allscreens.dart';
import 'tabs/tab1.dart';
import 'tabs/tab2.dart';
import 'tabs/tab3.dart';
import 'tabs/tab4.dart';
import 'utils/theme.dart';

class ScaffoldWithCustomNavBar extends StatefulWidget {
  const ScaffoldWithCustomNavBar({
    required this.child,
    super.key,
  });
  final Widget child;

  @override
  _ScaffoldWithCustomNavBarState createState() =>
      _ScaffoldWithCustomNavBarState();
}

class _ScaffoldWithCustomNavBarState extends State<ScaffoldWithCustomNavBar> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 3) {
      // Flip between User and Organizer modes
      context.read<AppCubit>().toggleMode();
    } else {
      final appMode = context.read<AppCubit>().state;

      if (appMode == AppMode.user) {
        switch (index) {
          case 0:
            GoRouter.of(context).go(Tab1.routeName);
            break;
          case 1:
            GoRouter.of(context).go(Tab2.routeName);
            break;
          case 2:
            GoRouter.of(context).go(Tab3.routeName);
            break;
        }
      } else if (appMode == AppMode.organizer) {
        switch (index) {
          case 0:
            GoRouter.of(context).go(OrganizerTab1.routeName);
            break;
          case 1:
            GoRouter.of(context).go(OrganizerTab2.routeName);
            break;
          case 2:
            GoRouter.of(context).go(OrganizerTab3.routeName);
            break;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appMode = context.watch<AppCubit>().state;

    return Scaffold(
      body: Stack(
        children: [
          widget.child,
          Positioned(
            left: 8.0.w,
            right: 8.0.w,
            bottom: 5.0.h,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GlassmorphicContainer(
                  height: 64.h,
                  width: double.maxFinite,
                  borderRadius: 10.0.r,
                  blur: 20,
                  // alignment: Alignment.bottomCenter,
                  border: 0.w,
                  linearGradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFF999999).withOpacity(0.2),
                        const Color((0xFF999999)).withOpacity(0.2),
                      ],
                      stops: const [
                        0.1,
                        1,
                      ]),
                  borderGradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFF999999).withOpacity(0.2),
                      const Color((0xFF999999)).withOpacity(0.2),
                    ],
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.only(right: 20.w, left: 40.w, bottom: 20.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(4, (index) {
                        return GestureDetector(
                          onTap: () => _onItemTapped(index),
                          child: Container(
                            height: 60.h,
                            width: index == 3 ? 92.w : 32.w,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 32.w,
                                  height: 4.h,
                                  decoration: BoxDecoration(
                                    color: index == _selectedIndex
                                        ? const Color(0xFFA67AEB)
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(20.r),
                                        bottomRight: Radius.circular(20.r)),
                                  ),
                                ),
                                _buildIconForIndex(index, appMode),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconForIndex(int index, AppMode mode) {
    bool isSelected = index == _selectedIndex;
    String assetPath = '';

    if (mode == AppMode.user) {
      switch (index) {
        case 0:
          assetPath = 'assets/auth/homeicon.svg';
          break;
        case 1:
          assetPath = 'assets/auth/searchtabicon.svg';
          break;
        case 2:
          assetPath = 'assets/auth/ticketicon.svg';
          break;
        case 3:
          return Container(
            height: 30.h,
            width: 92.w,
            decoration: BoxDecoration(
              color: const Color(0xFFA67AEB),
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Create Event ',
                  style: CustomTheme.theme.textTheme.labelLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                SvgPicture.asset(
                  'assets/auth/createeventicon.svg',
                  height: 6.37.h,
                  width: 8.05.w,
                )
              ],
            ),
          );
        default:
          return const SizedBox();
      }
    } else if (mode == AppMode.organizer) {
      switch (index) {
        case 0:
          assetPath = 'assets/auth/homeicon.svg';
          break;
        case 1:
          assetPath = 'assets/auth/insightsicon.svg';
          break;
        case 2:
          assetPath = 'assets/auth/scannericon.svg';
          break;
        case 3:
          return Container(
            height: 30.h,
            width: 92.w,
            decoration: BoxDecoration(
              color: const Color(0xFFA67AEB),
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Events ',
                  style: CustomTheme.theme.textTheme.labelLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                SvgPicture.asset(
                  'assets/auth/createeventicon.svg',
                  height: 6.37.h,
                  width: 8.05.w,
                )
              ],
            ),
          );
        default:
          return const SizedBox();
      }
    }

    // Apply color based on selection state
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        isSelected
            ? const Color(0xFFA67AEB)
            : const Color(0xFFE8E7E7).withOpacity(0.5),
        BlendMode.srcIn,
      ),
      child: SvgPicture.asset(assetPath),
    );
  }
}
