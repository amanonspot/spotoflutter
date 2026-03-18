import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../cubit/property_owner_cubit.dart';
import '../models/property_summary.dart';
import '../models/tenant_lead_preview.dart';
import '../widgets/owner_motion.dart';
import '../widgets/owner_premium_loader.dart';
import '../widgets/owner_responsive.dart';
import '../widgets/owner_sticky_bottom_nav.dart';
import 'property_listing_flow_screen.dart';

class OwnerDashboardScreen extends StatelessWidget {
  const OwnerDashboardScreen({super.key});

  static const String routeName = '/owner/dashboard';

  @override
  Widget build(BuildContext context) {
    final horizontal = OwnerResponsive.gutter(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: BlocBuilder<PropertyOwnerCubit, PropertyOwnerState>(
          builder: (context, state) {
            if (state.loadingState != OwnerFlowLoadingState.loaded) {
              return _DashboardSkeleton(horizontal: horizontal);
            }
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                horizontal,
                12.h,
                horizontal,
                OwnerResponsive.stickyBottomInset(context),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const OwnerEntrance(child: _HeaderRow()),
                  SizedBox(height: 24.h),
                  OwnerEntrance(
                    delay: const Duration(milliseconds: 40),
                    child: Text(
                      'Welcome ${state.draft.ownerName.isEmpty ? 'Aman' : state.draft.ownerName}',
                      style: TextStyle(
                        fontSize: OwnerResponsive.text(34, min: 30, max: 42),
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 22.h),
                  OwnerEntrance(
                    delay: const Duration(milliseconds: 80),
                    child: OutlinedButton(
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
                        padding:
                            EdgeInsets.symmetric(horizontal: 26.w, vertical: 13.h),
                      ),
                      child: Text(
                        'List Your Property',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: OwnerResponsive.text(18, min: 16, max: 21),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 22.h),
                  Text(
                    'September 2024',
                    style: TextStyle(
                      fontSize: OwnerResponsive.text(30, min: 24, max: 36),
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
                      padding:
                          EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                    ),
                    child: Text(
                      'Current Listing (${state.listingCount})',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: OwnerResponsive.text(16, min: 14, max: 18),
                      ),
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
                          style: TextStyle(
                            fontSize: OwnerResponsive.text(20, min: 17, max: 24),
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                  AnimatedSwitcher(
                    duration: OwnerMotion.short,
                    child: Text(
                      'Free Credit : ${state.freeCredits} Left',
                      key: ValueKey<int>(state.freeCredits),
                      style: TextStyle(
                        fontSize: OwnerResponsive.text(22, min: 18, max: 28),
                        color: const Color(0xFFB07BFF),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (state.securityHint != null) ...[
                    SizedBox(height: 10.h),
                    Text(
                      state.securityHint!,
                      style: TextStyle(
                        color: const Color(0xFFFFC57A),
                        fontSize: OwnerResponsive.text(13, min: 12, max: 15),
                      ),
                    ),
                  ],
                  SizedBox(height: 16.h),
                  Text(
                    'Tenants Looking for 1bhk  in HSR',
                    style: TextStyle(
                      fontSize: OwnerResponsive.text(24, min: 21, max: 30),
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Column(
                    key: const Key('tenant_leads_section'),
                    children: state.tenantLeads.map((lead) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 14.h),
                        child: _TenantLeadCard(
                          lead: lead,
                          unlockState: context
                              .read<PropertyOwnerCubit>()
                              .leadUnlockState(lead.id),
                          canUnlock: context
                              .read<PropertyOwnerCubit>()
                              .canUnlockLead(lead.id),
                          onUnlock: () async {
                            await context
                                .read<PropertyOwnerCubit>()
                                .unlockLead(lead.id);
                          },
                          onCall: () => _launchUri('tel:${lead.phone.replaceAll('-', '')}'),
                          onWhatsApp: () => _launchUri(
                            'https://wa.me/${lead.whatsAppNumber.replaceAll('+', '')}',
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: const OwnerStickyBottomNav(selectedIndex: 2),
    );
  }

  Future<void> _launchUri(String uri) async {
    final parsedUri = Uri.parse(uri);
    await launchUrl(parsedUri, mode: LaunchMode.externalApplication);
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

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
          OwnerFadeInMediaImage(
            mediaItem: summary.coverMedia,
            height: 300.h,
            fit: BoxFit.cover,
            borderRadius: 18.r,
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
                    fontSize: 26.sp.clamp(20, 26),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  summary.locality,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18.sp.clamp(14, 18),
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  '\u20B9${summary.rentPerMonth} / Month',
                  style: TextStyle(
                    color: const Color(0xFFB0F744),
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp.clamp(16, 20),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '\u20B9${summary.deposit} Deposit',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 18.sp.clamp(13, 18),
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

class _TenantLeadCard extends StatelessWidget {
  const _TenantLeadCard({
    required this.lead,
    required this.unlockState,
    required this.canUnlock,
    required this.onUnlock,
    required this.onCall,
    required this.onWhatsApp,
  });

  final TenantLeadPreview lead;
  final TenantLeadUnlockState unlockState;
  final bool canUnlock;
  final Future<void> Function() onUnlock;
  final VoidCallback onCall;
  final VoidCallback onWhatsApp;

  @override
  Widget build(BuildContext context) {
    final unlocked = unlockState.status == TenantLeadUnlockStatus.unlocked;
    final displayedPhone =
        unlocked ? unlockState.revealedPhone : lead.maskedPhone;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0E12),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFA67AEB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tenant',
            style: TextStyle(color: Colors.white70, fontSize: 16.sp.clamp(13, 16)),
          ),
          SizedBox(height: 2.h),
          Text(
            lead.name,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22.sp.clamp(18, 24),
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Phone no',
            style: TextStyle(color: Colors.white70, fontSize: 15.sp.clamp(12, 16)),
          ),
          SizedBox(height: 2.h),
          AnimatedSwitcher(
            duration: OwnerMotion.medium,
            switchInCurve: OwnerMotion.easeOut,
            child: Text(
              displayedPhone,
              key: ValueKey<String>(displayedPhone),
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.sp.clamp(16, 22),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: 12.h),
          AnimatedSwitcher(
            duration: OwnerMotion.medium,
            child: unlocked
                ? Row(
                    key: const ValueKey<String>('contact_actions'),
                    children: [
                      Expanded(
                        child: _ActionButton(
                          label: 'WhatsApp',
                          onTap: onWhatsApp,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: _ActionButton(
                          label: 'Call',
                          onTap: onCall,
                        ),
                      ),
                    ],
                  )
                : _SwipeUnlock(
                    key: const ValueKey<String>('swipe_unlock'),
                    enabled: canUnlock,
                    inProgress:
                        unlockState.status == TenantLeadUnlockStatus.unlocking,
                    onCompleted: onUnlock,
                  ),
          ),
        ],
      ),
    );
  }
}

class _SwipeUnlock extends StatefulWidget {
  const _SwipeUnlock({
    super.key,
    required this.enabled,
    required this.inProgress,
    required this.onCompleted,
  });

  final bool enabled;
  final bool inProgress;
  final Future<void> Function() onCompleted;

  @override
  State<_SwipeUnlock> createState() => _SwipeUnlockState();
}

class _SwipeUnlockState extends State<_SwipeUnlock> {
  double _progress = 0;
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final trackWidth = constraints.maxWidth;
        final knobSize = 34.h;
        final maxTravel = math.max(trackWidth - knobSize - 10.w, 1);
        final left = 5.w + (_progress * maxTravel);
        final canSlide = widget.enabled && !_busy && !widget.inProgress;
        final labelColor = canSlide ? Colors.white70 : Colors.white38;

        return GestureDetector(
          onHorizontalDragUpdate: canSlide
              ? (details) {
                  setState(() {
                    _progress = (_progress + (details.delta.dx / maxTravel))
                        .clamp(0.0, 1.0);
                  });
                }
              : null,
          onHorizontalDragEnd: canSlide
              ? (_) async {
                  if (_progress >= 0.85) {
                    setState(() {
                      _progress = 1;
                      _busy = true;
                    });
                    await widget.onCompleted();
                  } else {
                    setState(() => _progress = 0);
                  }
                  if (!mounted) return;
                  setState(() => _busy = false);
                }
              : null,
          child: Container(
            height: 44.h,
            decoration: BoxDecoration(
              color: widget.enabled ? const Color(0xFFA67AEB) : const Color(0xFF6F6484),
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Stack(
              children: [
                Center(
                  child: AnimatedOpacity(
                    duration: OwnerMotion.short,
                    opacity: 1 - (_progress * 0.6),
                    child: Text(
                      widget.inProgress ? 'Unlocking...' : 'Swipe To Unlock',
                      style: TextStyle(
                        color: labelColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 15.sp.clamp(13, 17),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 5.h,
                  left: left,
                  child: AnimatedContainer(
                    duration: OwnerMotion.short,
                    curve: OwnerMotion.easeOut,
                    width: knobSize,
                    height: knobSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black,
                      boxShadow: const <BoxShadow>[
                        BoxShadow(
                          color: Color(0x55000000),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OwnerPressable(
      onTap: onTap,
      child: Container(
        height: 40.h,
        decoration: BoxDecoration(
          color: const Color(0xFFA67AEB),
          borderRadius: BorderRadius.circular(8.r),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 17.sp.clamp(14, 18),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _DashboardSkeleton extends StatelessWidget {
  const _DashboardSkeleton({required this.horizontal});

  final double horizontal;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        horizontal,
        12.h,
        horizontal,
        OwnerResponsive.stickyBottomInset(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OwnerShimmerBox(height: 48, width: 48, radius: 24),
              OwnerShimmerBox(height: 48, width: 48, radius: 24),
            ],
          ),
          SizedBox(height: 24.h),
          const OwnerShimmerBox(height: 34, width: 220),
          SizedBox(height: 22.h),
          const OwnerShimmerBox(height: 48, width: 200, radius: 16),
          SizedBox(height: 22.h),
          const OwnerShimmerBox(height: 32, width: 170),
          SizedBox(height: 18.h),
          const OwnerShimmerBox(height: 46, width: 180, radius: 16),
          SizedBox(height: 22.h),
          OwnerShimmerBox(height: 300.h, radius: 18),
          SizedBox(height: 14.h),
          const OwnerShimmerBox(height: 46, width: 220, radius: 14),
          SizedBox(height: 24.h),
          const OwnerShimmerBox(height: 26, width: 160),
          SizedBox(height: 16.h),
          const OwnerShimmerBox(height: 180, radius: 16),
          SizedBox(height: 14.h),
          const OwnerShimmerBox(height: 180, radius: 16),
        ],
      ),
    );
  }
}
