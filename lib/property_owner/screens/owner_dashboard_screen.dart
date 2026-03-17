import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../cubit/property_owner_cubit.dart';
import '../models/property_summary.dart';
import 'property_listing_flow_screen.dart';

class OwnerDashboardScreen extends StatelessWidget {
  const OwnerDashboardScreen({super.key});

  static const String routeName = '/owner/dashboard';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: BlocBuilder<PropertyOwnerCubit, PropertyOwnerState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 110.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeaderRow(),
                  SizedBox(height: 24.h),
                  Text(
                    'Welcome ${state.draft.ownerName.isEmpty ? 'Aman' : state.draft.ownerName}',
                    style: TextStyle(
                      fontSize: 46.sp.clamp(24, 46),
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 22.h),
                  OutlinedButton(
                    key: const Key('list_property_cta'),
                    onPressed: () {
                      context.read<PropertyOwnerCubit>().startNewListing();
                      context.push(PropertyListingFlowScreen.routeName);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white70),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 13.h),
                    ),
                    child: Text(
                      'List Your Property',
                      style: TextStyle(color: Colors.white, fontSize: 24.sp.clamp(16, 24)),
                    ),
                  ),
                  SizedBox(height: 22.h),
                  Text(
                    'September 2024',
                    style: TextStyle(
                      fontSize: 38.sp.clamp(20, 38),
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 18.h),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white54),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                    ),
                    child: Text(
                      'Current Listing (${state.listingCount})',
                      style: TextStyle(color: Colors.white, fontSize: 20.sp.clamp(14, 20)),
                    ),
                  ),
                  SizedBox(height: 22.h),
                  if (state.currentListing != null) ...[
                    _ListingCard(summary: state.currentListing!),
                    SizedBox(height: 14.h),
                    SizedBox(
                      width: 220.w,
                      child: ElevatedButton(
                        key: const Key('edit_listing_button'),
                        onPressed: () {
                          context.read<PropertyOwnerCubit>().startEditingListing();
                          context.push(PropertyListingFlowScreen.routeName);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF111217),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                            side: const BorderSide(color: Color(0xFF2A2D36)),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                        ),
                        child: Text(
                          'Edit',
                          style: TextStyle(fontSize: 40.sp.clamp(16, 40), color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                  Text(
                    'Tenants Looking for 1bhk  in HSR',
                    style: TextStyle(
                      fontSize: 42.sp.clamp(22, 42),
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 14.h),
                  SizedBox(
                    key: const Key('tenant_leads_section'),
                    height: 220.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.tenantLeads.length,
                      separatorBuilder: (_, __) => SizedBox(width: 14.w),
                      itemBuilder: (context, index) {
                        final lead = state.tenantLeads[index];
                        return _TenantLeadCard(
                          name: lead.name,
                          phone: lead.phone,
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Free Credit : ${state.freeCredits} Left',
                    style: TextStyle(
                      fontSize: 34.sp.clamp(18, 34),
                      color: const Color(0xFFB07BFF),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          radius: 24.r,
          backgroundImage: const AssetImage('assets/auth/artist.jpg'),
        ),
        Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: const Color(0xFFA67AEB)),
          ),
          child: const Icon(Icons.notifications_none, color: Color(0xFFA67AEB)),
        ),
      ],
    );
  }
}

class _ListingCard extends StatelessWidget {
  const _ListingCard({required this.summary});

  final PropertySummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0E0F13),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
            child: Image.asset(
              summary.imagePath,
              height: 300.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(14.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  summary.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 26.sp.clamp(18, 26),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  summary.locality,
                  style: TextStyle(color: Colors.white70, fontSize: 18.sp.clamp(12, 18)),
                ),
                SizedBox(height: 6.h),
                Text(
                  '\u20B9${summary.rentPerMonth} / Month',
                  style: TextStyle(
                    color: const Color(0xFFB0F744),
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp.clamp(14, 20),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '\u20B9${summary.deposit} Deposit',
                  style: TextStyle(color: Colors.white54, fontSize: 18.sp.clamp(12, 18)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TenantLeadCard extends StatelessWidget {
  const _TenantLeadCard({
    required this.name,
    required this.phone,
  });

  final String name;
  final String phone;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 332.w,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0E12),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFA67AEB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tenant', style: TextStyle(color: Colors.white70, fontSize: 16.sp.clamp(12, 16))),
          SizedBox(height: 2.h),
          Text(
            name,
            style: TextStyle(color: Colors.white, fontSize: 28.sp.clamp(16, 28), fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 10.h),
          Text('Phone no', style: TextStyle(color: Colors.white70, fontSize: 16.sp.clamp(12, 16))),
          SizedBox(height: 2.h),
          Text(
            phone,
            style: TextStyle(color: Colors.white, fontSize: 24.sp.clamp(16, 24), fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 18.h),
          Container(
            height: 44.h,
            decoration: BoxDecoration(
              color: const Color(0xFFA67AEB),
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Row(
              children: [
                Container(
                  width: 30.w,
                  height: 30.w,
                  margin: EdgeInsets.symmetric(horizontal: 8.w),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black,
                  ),
                ),
                Text(
                  'Swipe To Unlock',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                    fontSize: 16.sp.clamp(13, 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
