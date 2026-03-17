import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../cubit/property_owner_cubit.dart';
import 'property_listing_flow_screen.dart';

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
          final listing = state.currentListing;
          if (listing == null) {
            return const Center(
              child: Text('No listing available', style: TextStyle(color: Colors.white)),
            );
          }

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 120.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: Image.asset(
                    listing.imagePath,
                    width: double.infinity,
                    height: 280.h,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 14.h),
                Text(
                  listing.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 30.sp.clamp(20, 30),
                  ),
                ),
                SizedBox(height: 6.h),
                Text(listing.locality, style: TextStyle(color: Colors.white70, fontSize: 20.sp.clamp(14, 20))),
                SizedBox(height: 8.h),
                Text(
                  '\u20B9${listing.rentPerMonth} / Month',
                  style: TextStyle(
                    color: const Color(0xFFA8ED39),
                    fontWeight: FontWeight.w700,
                    fontSize: 24.sp.clamp(15, 24),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '\u20B9${listing.deposit} Deposit',
                  style: TextStyle(color: Colors.white54, fontSize: 20.sp.clamp(13, 20)),
                ),
                SizedBox(height: 20.h),
                _LineItem(label: 'Property Type', value: listing.propertyType),
                _LineItem(label: 'BHK', value: listing.draft.bhkType ?? '-'),
                _LineItem(label: 'Furnishing', value: listing.draft.furnishing ?? '-'),
                _LineItem(label: 'Parking', value: listing.draft.parking ?? '-'),
                _LineItem(label: 'Address', value: listing.draft.streetArea),
                _LineItem(label: 'Owner', value: listing.draft.ownerName),
                _LineItem(label: 'Phone', value: listing.draft.phoneNumber),
                SizedBox(height: 16.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<PropertyOwnerCubit>().startEditingListing();
                      context.go(PropertyListingFlowScreen.routeName);
                    },
                    child: const Text('Edit Listing'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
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
              style: TextStyle(color: Colors.white, fontSize: 15.sp, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
