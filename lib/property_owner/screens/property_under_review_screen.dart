import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../cubit/property_owner_cubit.dart';
import 'owner_dashboard_screen.dart';
import '../widgets/owner_motion.dart';
import '../widgets/owner_premium_loader.dart';
import '../widgets/owner_responsive.dart';
import '../widgets/owner_sticky_bottom_nav.dart';

class PropertyUnderReviewScreen extends StatelessWidget {
  const PropertyUnderReviewScreen({super.key});

  static const String routeName = '/owner/review';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: BlocBuilder<PropertyOwnerCubit, PropertyOwnerState>(
          builder: (context, state) {
            if (state.loadingState != OwnerFlowLoadingState.loaded) {
              return Padding(
                padding: EdgeInsets.fromLTRB(
                  OwnerResponsive.gutter(context),
                  10.h,
                  OwnerResponsive.gutter(context),
                  OwnerResponsive.stickyBottomInset(context),
                ),
                child: const Column(
                  children: [
                    OwnerShimmerBox(height: 48, radius: 14),
                    SizedBox(height: 18),
                    OwnerShimmerBox(height: 26, width: 220),
                    SizedBox(height: 12),
                    OwnerShimmerBox(height: 18, width: 180),
                    SizedBox(height: 20),
                    OwnerShimmerBox(height: 320, radius: 18),
                  ],
                ),
              );
            }
            final listing = state.currentListing;
            if (listing == null) {
              return const Center(
                child: Text('No listing found',
                    style: TextStyle(color: Colors.white)),
              );
            }
            return Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[Color(0xFF050507), Color(0xFF160B2A)],
                ),
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  OwnerResponsive.gutter(context),
                  10.h,
                  OwnerResponsive.gutter(context),
                  OwnerResponsive.stickyBottomInset(context),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    OwnerEntrance(
                      child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _CircleButton(
                          icon: Icons.arrow_back_ios_new,
                          onTap: () =>
                              context.go(OwnerDashboardScreen.routeName),
                        ),
                        _CircleButton(
                          icon: Icons.person_outline,
                          onTap: () {},
                        ),
                      ],
                    ),
                    ),
                    SizedBox(height: 16.h),
                    const OwnerEntrance(
                      delay: Duration(milliseconds: 60),
                      child: Icon(Icons.hourglass_top, color: Colors.white, size: 56),
                    ),
                    SizedBox(height: 18.h),
                    OwnerEntrance(
                      delay: const Duration(milliseconds: 120),
                      child: Text(
                        'Property is under Review',
                        key: const Key('under_review_title'),
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: OwnerResponsive.text(32, min: 24, max: 36),
                        ),
                      ),
                    ),
                    SizedBox(height: 6.h),
                    OwnerEntrance(
                      delay: const Duration(milliseconds: 160),
                      child: Text(
                        'Usually Takes 30 mins',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: OwnerResponsive.text(18, min: 14, max: 22),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    OwnerEntrance(
                      delay: const Duration(milliseconds: 220),
                      child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF121319),
                        borderRadius: BorderRadius.circular(18.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          OwnerFadeInMediaImage(
                            mediaItem: listing.coverMedia,
                            height: 300.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            borderRadius: 18.r,
                          ),
                          Padding(
                            padding: EdgeInsets.all(14.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Rare Find',
                                  style: TextStyle(
                                    color: const Color(0xFFA67AEB),
                                    fontWeight: FontWeight.w700,
                                    fontSize: OwnerResponsive.text(16,
                                        min: 12, max: 18),
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  listing.title,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: OwnerResponsive.text(24,
                                        min: 18, max: 28),
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  listing.locality,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: OwnerResponsive.text(16,
                                        min: 12, max: 20),
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  '\u20B9${listing.rentPerMonth} / Month',
                                  style: TextStyle(
                                    color: const Color(0xFFA8ED39),
                                    fontWeight: FontWeight.w700,
                                    fontSize: OwnerResponsive.text(18,
                                        min: 14, max: 22),
                                  ),
                                ),
                                SizedBox(height: 2.h),
                                Text(
                                  '\u20B9${listing.deposit} Deposit',
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: OwnerResponsive.text(16,
                                        min: 12, max: 20),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )),
                    SizedBox(height: 16.h),
                    OwnerEntrance(
                      delay: const Duration(milliseconds: 280),
                      child: Row(
                      children: [
                        Expanded(
                          child: _PrimaryGhostButton(
                            key: const Key('review_listing_button'),
                            label: 'Go To Home',
                            onTap: () =>
                                context.go(OwnerDashboardScreen.routeName),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: _PrimaryGhostButton(
                            label: 'Need help?',
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        'Support will be available in the next phase.')),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: const OwnerStickyBottomNav(selectedIndex: 2),
    );
  }
}

class _PrimaryGhostButton extends StatelessWidget {
  const _PrimaryGhostButton(
      {super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white30),
        backgroundColor: const Color(0xFF2B2447),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r)),
        padding: EdgeInsets.symmetric(vertical: 12.h),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontSize: 18.sp.clamp(13, 18),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 46.w,
        height: 46.w,
        decoration: BoxDecoration(
          color: const Color(0xFF1A1B1F),
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: Colors.white24),
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}
