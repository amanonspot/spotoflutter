import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../cubit/property_owner_cubit.dart';
import 'property_listing_flow_screen.dart';
import '../widgets/owner_motion.dart';
import '../widgets/owner_premium_loader.dart';
import '../widgets/owner_responsive.dart';
import '../widgets/owner_sticky_bottom_nav.dart';

class PropertyListingPreviewScreen extends StatelessWidget {
  const PropertyListingPreviewScreen({super.key});

  static const String routeName = '/owner/listing-preview';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Review Listing'),
      ),
      body: BlocBuilder<PropertyOwnerCubit, PropertyOwnerState>(
        builder: (context, state) {
          if (state.loadingState != OwnerFlowLoadingState.loaded) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                OwnerResponsive.gutter(context),
                12.h,
                OwnerResponsive.gutter(context),
                OwnerResponsive.stickyBottomInset(context),
              ),
              child: const Column(
                children: [
                  OwnerShimmerBox(height: 280, radius: 16),
                  SizedBox(height: 14),
                  OwnerShimmerBox(height: 24, width: 260),
                  SizedBox(height: 10),
                  OwnerShimmerBox(height: 18, width: 140),
                  SizedBox(height: 22),
                  OwnerShimmerBox(height: 52, radius: 12),
                ],
              ),
            );
          }
          final listing = state.currentListing;
          if (listing == null) {
            return const Center(
              child: Text('No listing available',
                  style: TextStyle(color: Colors.white)),
            );
          }

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              OwnerResponsive.gutter(context),
              12.h,
              OwnerResponsive.gutter(context),
              OwnerResponsive.stickyBottomInset(context),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OwnerEntrance(
                  child: OwnerFadeInMediaImage(
                    mediaItem: listing.coverMedia,
                    width: double.infinity,
                    height: 280.h,
                    fit: BoxFit.cover,
                    borderRadius: 16.r,
                  ),
                ),
                SizedBox(height: 14.h),
                OwnerEntrance(
                  delay: const Duration(milliseconds: 60),
                  child: Text(
                    listing.title,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: OwnerResponsive.text(24, min: 18, max: 30),
                    ),
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  listing.locality,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: OwnerResponsive.text(16, min: 13, max: 20),
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '\u20B9${listing.rentPerMonth} / Month',
                  style: TextStyle(
                    color: const Color(0xFFA8ED39),
                    fontWeight: FontWeight.w700,
                    fontSize: OwnerResponsive.text(18, min: 14, max: 24),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '\u20B9${listing.deposit} Deposit',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: OwnerResponsive.text(16, min: 12, max: 20),
                  ),
                ),
                SizedBox(height: 20.h),
                _LineItem(label: 'Property Type', value: listing.propertyType),
                _LineItem(label: 'BHK', value: listing.draft.bhkType ?? '-'),
                _LineItem(
                    label: 'Furnishing',
                    value: listing.draft.furnishing ?? '-'),
                _LineItem(
                    label: 'Parking', value: listing.draft.parking ?? '-'),
                _LineItem(label: 'Address', value: listing.draft.streetArea),
                _LineItem(label: 'Owner', value: listing.draft.ownerName),
                _LineItem(label: 'Phone', value: listing.draft.phoneNumber),
                SizedBox(height: 16.h),
                OwnerEntrance(
                  delay: const Duration(milliseconds: 140),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<PropertyOwnerCubit>().startEditingListing();
                        context.go(PropertyListingFlowScreen.routeName);
                      },
                      child: const Text('Edit Listing'),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: const OwnerStickyBottomNav(selectedIndex: 2),
    );
  }
}

class _LineItem extends StatelessWidget {
  const _LineItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              label,
              style: TextStyle(color: Colors.white70, fontSize: 15.sp),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? '-' : value,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
