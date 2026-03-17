import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:pinput/pinput.dart';

import '../cubit/property_owner_cubit.dart';
import '../widgets/owner_motion.dart';
import '../widgets/owner_premium_loader.dart';
import 'owner_dashboard_screen.dart';
import 'property_under_review_screen.dart';
import '../widgets/owner_responsive.dart';

class PropertyListingFlowScreen extends StatefulWidget {
  const PropertyListingFlowScreen({super.key});

  static const String routeName = '/owner/listing';

  @override
  State<PropertyListingFlowScreen> createState() =>
      _PropertyListingFlowScreenState();
}

class _PropertyListingFlowScreenState extends State<PropertyListingFlowScreen> {
  final TextEditingController _keywordController = TextEditingController();

  @override
  void dispose() {
    _keywordController.dispose();
    super.dispose();
  }

  Future<void> _pickMoveInDate() async {
    final cubit = context.read<PropertyOwnerCubit>();
    final DateTime now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (selected != null) {
      cubit.updateMoveInDate(selected);
    }
  }

  void _handleBackNavigation(PropertyOwnerState state) {
    final cubit = context.read<PropertyOwnerCubit>();
    if (state.currentStep > 0) {
      cubit.previousStep();
      return;
    }
    if (Navigator.of(context).canPop()) {
      context.pop();
      return;
    }
    context.go(OwnerDashboardScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final horizontal = OwnerResponsive.gutter(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocBuilder<PropertyOwnerCubit, PropertyOwnerState>(
        builder: (context, state) {
          return PopScope<void>(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) {
              if (didPop) {
                return;
              }
              _handleBackNavigation(state);
            },
            child: SafeArea(
              child: () {
                if (state.loadingState != OwnerFlowLoadingState.loaded) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: 14.h),
                    child: const Column(
                      children: [
                        OwnerShimmerBox(height: 42, radius: 12),
                        SizedBox(height: 14),
                        OwnerShimmerBox(height: 8, radius: 4),
                        SizedBox(height: 18),
                        OwnerShimmerBox(height: 130, radius: 16),
                        SizedBox(height: 12),
                        OwnerShimmerBox(height: 130, radius: 16),
                        SizedBox(height: 12),
                        OwnerShimmerBox(height: 130, radius: 16),
                      ],
                    ),
                  );
                }
                if (_keywordController.text != state.draft.customKeywordInput) {
                  _keywordController.value = _keywordController.value.copyWith(
                    text: state.draft.customKeywordInput,
                    selection: TextSelection.collapsed(
                      offset: state.draft.customKeywordInput.length,
                    ),
                  );
                }
                return Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      child: Row(
                        children: [
                          IconButton(
                            key: const Key('property_form_back_button'),
                            onPressed: () => _handleBackNavigation(state),
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.white,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'SPOTO - List Your Property',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: OwnerResponsive.text(16, min: 13, max: 18),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: horizontal),
                      child: LinearProgressIndicator(
                        value: (state.currentStep + 1) / PropertyOwnerCubit.totalSteps,
                        minHeight: 6.h,
                        backgroundColor: const Color(0xFF272A33),
                        color: const Color(0xFFA8ED39),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(horizontal, 18.h, horizontal, 18.h),
                        child: OwnerEntrance(
                          key: ValueKey<int>(state.currentStep),
                          child: _stepContent(context, state),
                        ),
                      ),
                    ),
                  ],
                );
              }(),
            ),
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<PropertyOwnerCubit, PropertyOwnerState>(
        builder: (context, state) {
          final canProceed = context
              .read<PropertyOwnerCubit>()
              .canProceedFromStep(state.currentStep);
          final isFinalStep = state.currentStep == PropertyOwnerCubit.totalSteps - 1;
          final ctaLabel = isFinalStep
              ? (!state.ownerOtpSent
                  ? 'Send OTP'
                  : (!state.ownerOtpVerified ? 'Verify & Post' : 'Post For Review'))
              : 'Next';
          return SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(horizontal, 6.h, horizontal, 6.h),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  key: const Key('property_next_button'),
                  onPressed: canProceed
                      ? () {
                          final cubit = context.read<PropertyOwnerCubit>();
                          if (isFinalStep) {
                            if (!state.ownerOtpSent) {
                              final sent = cubit.requestOwnerOtp();
                              if (sent) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'OTP sent. For review build, enter any 4 digits.',
                                    ),
                                  ),
                                );
                              }
                              return;
                            }
                            if (!state.ownerOtpVerified) {
                              final verified = cubit.verifyOwnerOtp();
                              if (!verified) {
                                final hint = cubit.state.securityHint;
                                if (hint != null && hint.isNotEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(hint)),
                                  );
                                }
                                return;
                              }
                            }
                            final success = cubit.submitListing();
                            if (success) {
                              context.go(PropertyUnderReviewScreen.routeName);
                            }
                            return;
                          }
                          cubit.nextStep();
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA67AEB),
                    disabledBackgroundColor: const Color(0xFF595959),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r)),
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                  ),
                  child: Text(
                    ctaLabel,
                    style: TextStyle(
                      fontSize: OwnerResponsive.text(17, min: 15, max: 18),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _stepContent(BuildContext context, PropertyOwnerState state) {
    switch (state.currentStep) {
      case 0:
        return _PropertyTypeStep(state: state);
      case 1:
        return _PropertyDetailsStep(state: state);
      case 2:
        return _MediaAndKeywordStep(
          state: state,
          keywordController: _keywordController,
        );
      case 3:
        return _PricingStep(
          state: state,
          onPickDate: _pickMoveInDate,
        );
      case 4:
        return _LocationVerificationStep(state: state);
      case 5:
        return _OwnerContactStep(state: state);
      default:
        return const SizedBox.shrink();
    }
  }
}

class _PropertyTypeStep extends StatelessWidget {
  const _PropertyTypeStep({required this.state});

  final PropertyOwnerState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyOwnerCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepTitle(title: 'Select Property Type'),
        SizedBox(height: 14.h),
        ...PropertyOwnerCubit.propertyTypes.map((type) {
          final selected = state.draft.propertyType == type;
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: _SelectionCard(
              key: Key('property_type_$type'),
              text: type,
              selected: selected,
              onTap: () => cubit.updatePropertyType(type),
            ),
          );
        }),
      ],
    );
  }
}

class _PropertyDetailsStep extends StatelessWidget {
  const _PropertyDetailsStep({required this.state});

  final PropertyOwnerState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyOwnerCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepTitle(title: 'Property Details'),
        SizedBox(height: 16.h),
        _SectionCard(
          title: 'BHK type',
          child: Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: PropertyOwnerCubit.bhkOptions.map((bhk) {
              return _ChoiceChipTile(
                label: bhk,
                selected: state.draft.bhkType == bhk,
                onTap: () => cubit.updateBhkType(bhk),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 14.h),
        _SectionCard(
          title: 'Furnishing',
          child: Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: PropertyOwnerCubit.furnishingOptions.map((furnishing) {
              return _ChoiceChipTile(
                label: furnishing,
                selected: state.draft.furnishing == furnishing,
                onTap: () => cubit.updateFurnishing(furnishing),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 14.h),
        _SectionCard(
          title: 'Amenities',
          child: Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: PropertyOwnerCubit.amenitiesOptions.map((amenity) {
              return _ChoiceChipTile(
                label: amenity,
                selected: state.draft.amenities.contains(amenity),
                onTap: () => cubit.toggleAmenity(amenity),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 14.h),
        _SectionCard(
          title: 'Parking',
          child: Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: PropertyOwnerCubit.parkingOptions.map((parking) {
              return _ChoiceChipTile(
                label: parking,
                selected: state.draft.parking == parking,
                onTap: () => cubit.updateParking(parking),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _MediaAndKeywordStep extends StatelessWidget {
  const _MediaAndKeywordStep({
    required this.state,
    required this.keywordController,
  });

  final PropertyOwnerState state;
  final TextEditingController keywordController;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyOwnerCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepTitle(title: 'Cover + Keywords'),
        SizedBox(height: 16.h),
        GestureDetector(
          key: const Key('add_property_photos_button'),
          onTap: () async {
            final result = await cubit.pickImagesFromGallery();
            if (!context.mounted) {
              return;
            }
            if (result.message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(result.message!)),
              );
            }
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            decoration: BoxDecoration(
              color: const Color(0xFF121319),
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(color: Colors.white60),
            ),
            child: Row(
              children: [
                Container(
                  width: 42.w,
                  height: 42.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: Colors.white60),
                  ),
                  child: const Icon(Icons.add, color: Colors.white70),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Add Property Photos',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22.sp.clamp(16, 22),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'Best fit 1080 x 1350 (4:5). Up to ${PropertyOwnerCubit.maxMediaCount} photos.',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 14.sp.clamp(12, 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          'Cover',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20.sp.clamp(15, 22),
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 10.h),
        if (state.draft.mediaItems.isEmpty)
          Container(
            key: const Key('property_media_empty_state'),
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: Colors.white38),
              color: const Color(0xFF101216),
            ),
            child: Text(
              'No property photos added yet. Tap "Add Property Photos" to upload.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15.sp.clamp(13, 17),
              ),
            ),
          )
        else
          SizedBox(
            height: 168.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.draft.mediaItems.length,
              separatorBuilder: (_, __) => SizedBox(width: 10.w),
              itemBuilder: (context, index) {
                final selected = state.draft.coverImageIndex == index;
                final mediaItem = state.draft.mediaItems[index];
                return GestureDetector(
                  key: Key('property_media_card_$index'),
                  onTap: () => cubit.setCoverImage(index),
                  child: Stack(
                    children: [
                      Container(
                        width: 150.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: selected
                                ? const Color(0xFFA8ED39)
                                : Colors.white54,
                            width: selected ? 2 : 1,
                          ),
                        ),
                        child: OwnerFadeInMediaImage(
                          mediaItem: mediaItem,
                          fit: BoxFit.cover,
                          height: 168.h,
                          width: 150.w,
                          borderRadius: 12.r,
                        ),
                      ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: GestureDetector(
                          onTap: () => cubit.removeImageAt(index),
                          child: Container(
                            width: 24.w,
                            height: 24.w,
                            decoration: const BoxDecoration(
                              color: Color(0xFFA8ED39),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.close, size: 16, color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        SizedBox(height: 18.h),
        Text('Add keyword',
            style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700)),
        SizedBox(height: 10.h),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: PropertyOwnerCubit.keywordOptions.map((keyword) {
            return _ChoiceChipTile(
              label: keyword,
              selected: state.draft.keywords.contains(keyword),
              onTap: () => cubit.toggleKeyword(keyword),
            );
          }).toList(),
        ),
        SizedBox(height: 14.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: state.draft.keywords.map((keyword) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              decoration: BoxDecoration(
                color: const Color(0xFFA8ED39),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(keyword,
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.sp)),
                  SizedBox(width: 5.w),
                  GestureDetector(
                    onTap: () => cubit.removeKeyword(keyword),
                    child: const Icon(Icons.close,
                        size: 14, color: Colors.black87),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 18.h),
        Text('Add custom keyword',
            style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700)),
        SizedBox(height: 8.h),
        Row(
          children: [
            Expanded(
              child: TextField(
                key: const Key('custom_keyword_input'),
                controller: keywordController,
                onChanged: cubit.setCustomKeywordInput,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: _ownerInputFontSize(),
                ),
                decoration: _inputDecoration('ITPL'),
              ),
            ),
            SizedBox(width: 10.w),
            ElevatedButton(
              key: const Key('add_custom_keyword_button'),
              onPressed: cubit.addCustomKeyword,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
              child: const Text('Add', style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ],
    );
  }
}

class _PricingStep extends StatelessWidget {
  const _PricingStep({
    required this.state,
    required this.onPickDate,
  });

  final PropertyOwnerState state;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyOwnerCubit>();
    final dateText = state.draft.moveInDate == null
        ? 'Select date'
        : DateFormat('dd MMM yyyy').format(state.draft.moveInDate!);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepTitle(title: 'Pricing & Availability'),
        SizedBox(height: 16.h),
        _SectionCard(
          title: 'Property Size',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${state.draft.propertySize.toInt()} sq feet',
                  style: TextStyle(color: Colors.white70, fontSize: 13.sp)),
              Slider(
                value: state.draft.propertySize,
                onChanged: cubit.updatePropertySize,
                min: 0,
                max: 5000,
                activeColor: const Color(0xFFA8ED39),
              ),
            ],
          ),
        ),
        SizedBox(height: 14.h),
        TextFormField(
          keyboardType: TextInputType.number,
          onChanged: cubit.updateMonthlyRent,
          initialValue: state.draft.monthlyRent,
          style: TextStyle(
            color: Colors.white,
            fontSize: _ownerInputFontSize(),
          ),
          decoration: _inputDecoration('Monthly Rent (\u20B9)'),
        ),
        SizedBox(height: 14.h),
        TextFormField(
          keyboardType: TextInputType.number,
          onChanged: cubit.updateSecurityDeposit,
          initialValue: state.draft.securityDeposit,
          style: TextStyle(
            color: Colors.white,
            fontSize: _ownerInputFontSize(),
          ),
          decoration: _inputDecoration('Security Deposit (\u20B9)'),
        ),
        SizedBox(height: 14.h),
        GestureDetector(
          onTap: state.draft.moveInImmediately ? null : onPickDate,
          child: AbsorbPointer(
            child: TextFormField(
              style: TextStyle(
                color: Colors.white,
                fontSize: _ownerInputFontSize(),
              ),
              decoration: _inputDecoration('Available to Move In: $dateText'),
            ),
          ),
        ),
        SizedBox(height: 10.h),
        OutlinedButton(
          onPressed: () =>
              cubit.setMoveInImmediately(!state.draft.moveInImmediately),
          child: Text(state.draft.moveInImmediately
              ? 'Immediately selected'
              : 'Immediately'),
        ),
      ],
    );
  }
}

class _LocationVerificationStep extends StatelessWidget {
  const _LocationVerificationStep({required this.state});

  final PropertyOwnerState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyOwnerCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepTitle(title: 'Location & Verification'),
        SizedBox(height: 16.h),
        _SectionCard(
          title: 'Confirm Map Location',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                onChanged: cubit.updateSearchArea,
                initialValue: state.draft.searchArea,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: _ownerInputFontSize(),
                ),
                decoration: _inputDecoration('Search for area, street name...'),
              ),
              SizedBox(height: 12.h),
              Wrap(
                spacing: 10.w,
                runSpacing: 10.h,
                children: PropertyOwnerCubit.localityOptions.map((locality) {
                  return _ChoiceChipTile(
                    label: locality,
                    selected: state.draft.selectedLocality == locality,
                    onTap: () => cubit.updateLocality(locality),
                  );
                }).toList(),
              ),
              SizedBox(height: 12.h),
              Container(
                height: 170.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: const Color(0xFFA8ED39)),
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14.r),
                      child: Image.asset(
                        'assets/property/map_preview.png',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (_, __, ___) => Image.asset(
                          'assets/auth/temp_image.png',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10.w,
                      bottom: 10.h,
                      child: const CircleAvatar(
                        backgroundColor: Colors.black87,
                        child: Icon(Icons.gps_fixed, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 14.h),
        TextFormField(
          onChanged: cubit.updateFlatAddress,
          initialValue: state.draft.flatAddress,
          style: TextStyle(
            color: Colors.white,
            fontSize: _ownerInputFontSize(),
          ),
          decoration: _inputDecoration('Flat, House No., Building, Apartment'),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          onChanged: cubit.updateStreetArea,
          initialValue: state.draft.streetArea,
          style: TextStyle(
            color: Colors.white,
            fontSize: _ownerInputFontSize(),
          ),
          decoration: _inputDecoration('Street, Locality, Area'),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          onChanged: cubit.updateLandmark,
          initialValue: state.draft.landmark,
          style: TextStyle(
            color: Colors.white,
            fontSize: _ownerInputFontSize(),
          ),
          decoration: _inputDecoration('Landmark'),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          onChanged: cubit.updateGoogleMapsLink,
          initialValue: state.draft.googleMapsLink,
          style: TextStyle(
            color: Colors.white,
            fontSize: _ownerInputFontSize(),
          ),
          decoration: _inputDecoration('Google Maps Location Link'),
        ),
        SizedBox(height: 12.h),
        Text(
          'Upload Verification Document',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20.sp.clamp(16, 22),
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 8.h),
        GestureDetector(
          key: const Key('upload_owner_document_button'),
          onTap: () => _showOwnerDocPicker(context, cubit),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: const Color(0xFF121319),
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: Colors.white54),
            ),
            child: Row(
              children: [
                Container(
                  width: 34.w,
                  height: 34.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: Colors.white54),
                  ),
                  child: const Icon(Icons.add, color: Colors.white70),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    state.draft.ownerDocName.isEmpty
                        ? 'Add Electricity Bill, Wifi Bill etc...'
                        : state.draft.ownerDocName,
                    style: TextStyle(
                      color: state.draft.ownerDocName.isEmpty
                          ? Colors.white54
                          : Colors.white,
                      fontSize: _ownerPlaceholderFontSize(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          onChanged: cubit.updateEmployeeCode,
          initialValue: state.draft.employeeCode,
          style: TextStyle(
            color: Colors.white,
            fontSize: _ownerInputFontSize(),
          ),
          decoration: _inputDecoration('Employee Code (if listed by SPOTO)'),
        ),
      ],
    );
  }

  Future<void> _showOwnerDocPicker(
    BuildContext context,
    PropertyOwnerCubit cubit,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF111217),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  key: const Key('owner_doc_pick_gallery'),
                  leading: const Icon(Icons.photo_library, color: Colors.white),
                  title: const Text('Choose From Gallery',
                      style: TextStyle(color: Colors.white)),
                  onTap: () async {
                    Navigator.of(sheetContext).pop();
                    final result = await cubit.pickOwnerDocumentFromGallery();
                    if (!context.mounted || result.message == null) {
                      return;
                    }
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(result.message!)));
                  },
                ),
                ListTile(
                  key: const Key('owner_doc_pick_files'),
                  leading: const Icon(Icons.insert_drive_file, color: Colors.white),
                  title: const Text('Choose From Files',
                      style: TextStyle(color: Colors.white)),
                  onTap: () async {
                    Navigator.of(sheetContext).pop();
                    final result = await cubit.pickOwnerDocumentFromFiles();
                    if (!context.mounted || result.message == null) {
                      return;
                    }
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(result.message!)));
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OwnerContactStep extends StatelessWidget {
  const _OwnerContactStep({required this.state});

  final PropertyOwnerState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyOwnerCubit>();
    final showOtpStep = state.ownerOtpSent && !state.ownerOtpVerified;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepTitle(title: 'Owner Details'),
        SizedBox(height: 14.h),
        Text(
          'Owner Name',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20.sp.clamp(16, 22),
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          onChanged: cubit.updateOwnerName,
          initialValue: state.draft.ownerName,
          style: TextStyle(
            color: Colors.white,
            fontSize: _ownerInputFontSize(),
          ),
          decoration: _inputDecoration('Enter Full Name'),
        ),
        SizedBox(height: 12.h),
        Text(
          'Phone Number',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20.sp.clamp(16, 22),
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 2.h),
          decoration: BoxDecoration(
            color: const Color(0xFF121319),
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: Colors.white54),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF44454A),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  '🇮🇳  +91',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sp.clamp(14, 22),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: TextFormField(
                  key: const Key('owner_phone_input'),
                  keyboardType: TextInputType.phone,
                  onChanged: cubit.updatePhoneNumber,
                  initialValue: state.draft.phoneNumber,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: _ownerInputFontSize(),
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Enter mobile number',
                    hintStyle: TextStyle(
                      color: Colors.white54,
                      fontSize: _ownerPlaceholderFontSize(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showOtpStep) ...[
          SizedBox(height: 24.h),
          Align(
            alignment: Alignment.center,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 360.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'To confirm your listing please enter the OTP sent to your phone number',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: _ownerHelperFontSize(),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    cubit.maskedOwnerPhone(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: _ownerHelperFontSize(),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Pinput(
                    key: const Key('owner_otp_input'),
                    length: 4,
                    mainAxisAlignment: MainAxisAlignment.center,
                    keyboardType: TextInputType.number,
                    onChanged: cubit.updateOwnerOtpInput,
                    defaultPinTheme: PinTheme(
                      width: 62.w.clamp(56.0, 68.0).toDouble(),
                      height: 62.w.clamp(56.0, 68.0).toDouble(),
                      decoration: BoxDecoration(
                        color: const Color(0xFF101216),
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(color: Colors.white24),
                      ),
                      textStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 22.sp.clamp(18, 24).toDouble(),
                        height: 1,
                      ),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      key: const Key('owner_resend_otp_button'),
                      onPressed: state.ownerOtpResendSeconds == 0
                          ? () {
                              final resent = cubit.resendOwnerOtp();
                              if (!resent) {
                                return;
                              }
                            }
                          : null,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFA8ED39)),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child: Text(
                        state.ownerOtpResendSeconds == 0
                            ? 'Resend link'
                            : 'Resend in ${state.ownerOtpResendSeconds}s',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: _ownerHelperFontSize(),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 22.h),
                  Text(
                    'By continuing you agree to our Terms of service, privacy policy, content policy',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: _ownerHelperFontSize(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _StepTitle extends StatelessWidget {
  const _StepTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 28.sp.clamp(20, 28),
        color: Colors.white,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFF121319),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: Colors.white54),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp)),
          SizedBox(height: 10.h),
          child,
        ],
      ),
    );
  }
}

class _ChoiceChipTile extends StatelessWidget {
  const _ChoiceChipTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFA8ED39) : const Color(0xFF161920),
          borderRadius: BorderRadius.circular(10.r),
          border:
              Border.all(color: selected ? Colors.transparent : Colors.white24),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.black : Colors.white70,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _SelectionCard extends StatelessWidget {
  const _SelectionCard({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 92.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFA8ED39) : const Color(0xFF14161C),
          borderRadius: BorderRadius.circular(16.r),
          border:
              Border.all(color: selected ? Colors.transparent : Colors.white54),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: selected ? Colors.black : Colors.white,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              fontSize: 18.sp.clamp(14, 18),
            ),
          ),
        ),
      ),
    );
  }
}

InputDecoration _inputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(
      color: Colors.white54,
      fontSize: _ownerPlaceholderFontSize(),
      fontWeight: FontWeight.w500,
    ),
    filled: true,
    fillColor: const Color(0xFF121319),
    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14.r),
      borderSide: const BorderSide(color: Colors.white54),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14.r),
      borderSide: const BorderSide(color: Color(0xFFA8ED39)),
    ),
  );
}

double _ownerInputFontSize() => 16.sp.clamp(16, 18).toDouble();

double _ownerPlaceholderFontSize() => 14.sp.clamp(14, 16).toDouble();

double _ownerHelperFontSize() => 14.sp.clamp(12, 16).toDouble();
