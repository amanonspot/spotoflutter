import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../cubit/property_owner_cubit.dart';
import 'property_under_review_screen.dart';

class PropertyListingFlowScreen extends StatefulWidget {
  const PropertyListingFlowScreen({super.key});

  static const String routeName = '/owner/listing';

  @override
  State<PropertyListingFlowScreen> createState() => _PropertyListingFlowScreenState();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: BlocBuilder<PropertyOwnerCubit, PropertyOwnerState>(
          builder: (context, state) {
            final canProceed = context.read<PropertyOwnerCubit>().canProceedFromStep(state.currentStep);
            if (_keywordController.text != state.draft.customKeywordInput) {
              _keywordController.value = _keywordController.value.copyWith(
                text: state.draft.customKeywordInput,
                selection: TextSelection.collapsed(offset: state.draft.customKeywordInput.length),
              );
            }
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                      ),
                      Text(
                        'SPOTO - List Your Property',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.sp.clamp(14, 18),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: LinearProgressIndicator(
                    value: (state.currentStep + 1) / PropertyOwnerCubit.totalSteps,
                    minHeight: 6.h,
                    backgroundColor: const Color(0xFF272A33),
                    color: const Color(0xFFA8ED39),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(24.w, 22.h, 24.w, 24.h),
                    child: _stepContent(context, state),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 22.h),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      key: const Key('property_next_button'),
                      onPressed: canProceed
                          ? () {
                              final cubit = context.read<PropertyOwnerCubit>();
                              if (state.currentStep == PropertyOwnerCubit.totalSteps - 1) {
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
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                      ),
                      child: Text(
                        state.currentStep == PropertyOwnerCubit.totalSteps - 1 ? 'Submit' : 'Next',
                        style: TextStyle(fontSize: 16.sp.clamp(14, 16), fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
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
        Text('Cover', style: TextStyle(color: Colors.white, fontSize: 16.sp, fontWeight: FontWeight.w700)),
        SizedBox(height: 10.h),
        SizedBox(
          height: 140.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: state.draft.imagePaths.length,
            separatorBuilder: (_, __) => SizedBox(width: 10.w),
            itemBuilder: (context, index) {
              final selected = state.draft.coverImageIndex == index;
              return GestureDetector(
                onTap: () => cubit.setCoverImage(index),
                child: Stack(
                  children: [
                    Container(
                      width: 140.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: selected ? const Color(0xFFA8ED39) : Colors.white54,
                          width: selected ? 2 : 1,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: Image.asset(state.draft.imagePaths[index], fit: BoxFit.cover),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: GestureDetector(
                        onTap: () => cubit.removeImageAt(index),
                        child: Container(
                          width: 20.w,
                          height: 20.w,
                          decoration: const BoxDecoration(color: Colors.black87, shape: BoxShape.circle),
                          child: const Icon(Icons.close, size: 14, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 10.h),
        OutlinedButton(
          onPressed: cubit.addSampleImage,
          child: const Text('Add sample photo'),
        ),
        SizedBox(height: 18.h),
        Text('Add keyword', style: TextStyle(color: Colors.white, fontSize: 16.sp, fontWeight: FontWeight.w700)),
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
                  Text(keyword, style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 12.sp)),
                  SizedBox(width: 5.w),
                  GestureDetector(
                    onTap: () => cubit.removeKeyword(keyword),
                    child: const Icon(Icons.close, size: 14, color: Colors.black87),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 18.h),
        Text('Add custom keyword', style: TextStyle(color: Colors.white, fontSize: 16.sp, fontWeight: FontWeight.w700)),
        SizedBox(height: 8.h),
        Row(
          children: [
            Expanded(
              child: TextField(
                key: const Key('custom_keyword_input'),
                controller: keywordController,
                onChanged: cubit.setCustomKeywordInput,
                style: const TextStyle(color: Colors.white),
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
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Monthly Rent (\u20B9)'),
        ),
        SizedBox(height: 14.h),
        TextFormField(
          keyboardType: TextInputType.number,
          onChanged: cubit.updateSecurityDeposit,
          initialValue: state.draft.securityDeposit,
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Security Deposit (\u20B9)'),
        ),
        SizedBox(height: 14.h),
        GestureDetector(
          onTap: state.draft.moveInImmediately ? null : onPickDate,
          child: AbsorbPointer(
            child: TextFormField(
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Available to Move In: $dateText'),
            ),
          ),
        ),
        SizedBox(height: 10.h),
        OutlinedButton(
          onPressed: () => cubit.setMoveInImmediately(!state.draft.moveInImmediately),
          child: Text(state.draft.moveInImmediately ? 'Immediately selected' : 'Immediately'),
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
                style: const TextStyle(color: Colors.white),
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
                  image: const DecorationImage(
                    image: AssetImage('assets/auth/temp_image.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.all(10.w),
                child: const CircleAvatar(
                  backgroundColor: Colors.black87,
                  child: Icon(Icons.gps_fixed, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 14.h),
        TextFormField(
          onChanged: cubit.updateFlatAddress,
          initialValue: state.draft.flatAddress,
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Flat, House No., Building, Apartment'),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          onChanged: cubit.updateStreetArea,
          initialValue: state.draft.streetArea,
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Street, Locality, Area'),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          onChanged: cubit.updateLandmark,
          initialValue: state.draft.landmark,
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Landmark'),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          onChanged: cubit.updateGoogleMapsLink,
          initialValue: state.draft.googleMapsLink,
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Google Maps Location Link'),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          onChanged: cubit.updateOwnerDocName,
          initialValue: state.draft.ownerDocName,
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Owner Verification Document'),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          onChanged: cubit.updateEmployeeCode,
          initialValue: state.draft.employeeCode,
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Employee Code (if listed by SPOTO)'),
        ),
      ],
    );
  }
}

class _OwnerContactStep extends StatelessWidget {
  const _OwnerContactStep({required this.state});

  final PropertyOwnerState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyOwnerCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepTitle(title: 'Owner Details'),
        SizedBox(height: 14.h),
        TextFormField(
          onChanged: cubit.updateOwnerName,
          initialValue: state.draft.ownerName,
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Owner Name'),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          keyboardType: TextInputType.phone,
          onChanged: cubit.updatePhoneNumber,
          initialValue: state.draft.phoneNumber,
          style: const TextStyle(color: Colors.white),
          decoration: _inputDecoration('Phone Number (+91)'),
        ),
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
          Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16.sp)),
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
          border: Border.all(color: selected ? Colors.transparent : Colors.white24),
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
          border: Border.all(color: selected ? Colors.transparent : Colors.white54),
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
    hintStyle: const TextStyle(color: Colors.white54),
    filled: true,
    fillColor: const Color(0xFF121319),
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
