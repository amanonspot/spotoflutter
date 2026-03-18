import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../screens/property_listing_flow_screen.dart';
import '../widgets/owner_motion.dart';
import '../widgets/owner_premium_loader.dart';
import '../widgets/owner_responsive.dart';
import '../widgets/owner_sticky_bottom_nav.dart';

class OwnerLandingScreen extends StatelessWidget {
  const OwnerLandingScreen({super.key});

  static const String routeName = '/owner/landing';

  @override
  Widget build(BuildContext context) {
    final horizontal = OwnerResponsive.gutter(context);
    final heroHeight =
        (OwnerResponsive.height(context) * 0.42).clamp(280.0, 440.0);
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: OwnerDeferredReveal(
          skeleton: _LandingSkeleton(heroHeight: heroHeight, horizontal: horizontal),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(horizontal, 14.h, horizontal,
                    OwnerResponsive.stickyBottomInset(context)),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                      minHeight: constraints.maxHeight -
                          OwnerResponsive.stickyBottomInset(context)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const OwnerEntrance(child: _LandingHeader()),
                      SizedBox(height: OwnerResponsive.space(context, 36)),
                      OwnerEntrance(
                        delay: const Duration(milliseconds: 80),
                        child: Text(
                          'Get Verified Tenants Faster',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: OwnerResponsive.text(20, min: 16, max: 26),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: OwnerResponsive.space(context, 10)),
                      OwnerEntrance(
                        delay: const Duration(milliseconds: 140),
                        child: Text(
                          'List Your Property On SPOTO\nfor Free.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: OwnerResponsive.text(36, min: 26, max: 44),
                            fontWeight: FontWeight.w700,
                            height: 1.15,
                          ),
                        ),
                      ),
                      SizedBox(height: OwnerResponsive.space(context, 24)),
                      OwnerEntrance(
                        delay: const Duration(milliseconds: 220),
                        child: Center(
                          child: OwnerFadeInAssetImage(
                            assetPath: 'assets/property/owner_landing_hero.png',
                            key: const Key('owner_landing_hero'),
                            fit: BoxFit.cover,
                            height: heroHeight,
                            borderRadius: 24.r,
                          ),
                        ),
                      ),
                      SizedBox(height: OwnerResponsive.space(context, 24)),
                      OwnerEntrance(
                        delay: const Duration(milliseconds: 280),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            key: const Key('owner_landing_cta'),
                            onPressed: () => context.go(PropertyListingFlowScreen.routeName),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFA67AEB),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r)),
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                            ),
                            child: Text(
                              'List Your Property',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize:
                                    OwnerResponsive.text(16, min: 14, max: 18),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: const OwnerStickyBottomNav(selectedIndex: 0),
    );
  }
}

class _LandingHeader extends StatelessWidget {
  const _LandingHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          radius: 23.r,
          backgroundImage: const AssetImage('assets/auth/artist.jpg'),
        ),
        Container(
          width: 52.w,
          height: 52.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white54),
          ),
          child: const Icon(Icons.notifications_none, color: Colors.white70),
        ),
      ],
    );
  }
}

class _LandingSkeleton extends StatelessWidget {
  const _LandingSkeleton({
    required this.heroHeight,
    required this.horizontal,
  });

  final double heroHeight;
  final double horizontal;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(horizontal, 14.h, horizontal,
          OwnerResponsive.stickyBottomInset(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              OwnerShimmerBox(height: 48, width: 48, radius: 24),
              OwnerShimmerBox(height: 52, width: 52, radius: 26),
            ],
          ),
          SizedBox(height: OwnerResponsive.space(context, 34)),
          const OwnerShimmerBox(height: 24, width: 220),
          SizedBox(height: OwnerResponsive.space(context, 14)),
          const OwnerShimmerBox(height: 36, width: double.infinity),
          SizedBox(height: OwnerResponsive.space(context, 10)),
          const OwnerShimmerBox(height: 36, width: 230),
          SizedBox(height: OwnerResponsive.space(context, 24)),
          OwnerShimmerBox(height: heroHeight, radius: 24),
          SizedBox(height: OwnerResponsive.space(context, 24)),
          const OwnerShimmerBox(height: 52, radius: 12),
        ],
      ),
    );
  }
}
