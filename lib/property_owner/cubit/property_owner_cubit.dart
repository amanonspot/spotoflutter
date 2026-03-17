import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/property_listing_draft.dart';
import '../models/property_summary.dart';
import '../models/tenant_lead_preview.dart';

class PropertyOwnerState {
  const PropertyOwnerState({
    required this.currentStep,
    required this.draft,
    required this.currentListing,
    required this.tenantLeads,
    required this.freeCredits,
    required this.isEditing,
  });

  final int currentStep;
  final PropertyListingDraft draft;
  final PropertySummary? currentListing;
  final List<TenantLeadPreview> tenantLeads;
  final int freeCredits;
  final bool isEditing;

  int get listingCount => currentListing == null ? 0 : 1;

  PropertyOwnerState copyWith({
    int? currentStep,
    PropertyListingDraft? draft,
    PropertySummary? currentListing,
    bool clearCurrentListing = false,
    List<TenantLeadPreview>? tenantLeads,
    int? freeCredits,
    bool? isEditing,
  }) {
    return PropertyOwnerState(
      currentStep: currentStep ?? this.currentStep,
      draft: draft ?? this.draft,
      currentListing:
          clearCurrentListing ? null : (currentListing ?? this.currentListing),
      tenantLeads: tenantLeads ?? this.tenantLeads,
      freeCredits: freeCredits ?? this.freeCredits,
      isEditing: isEditing ?? this.isEditing,
    );
  }
}

class PropertyOwnerCubit extends Cubit<PropertyOwnerState> {
  PropertyOwnerCubit()
      : super(
          PropertyOwnerState(
            currentStep: 0,
            draft: PropertyListingDraft.initial().copyWith(
              propertyType: 'Flat in a Gated Society',
              bhkType: '1 bhk',
              furnishing: 'Fully',
              parking: '2W',
              monthlyRent: '20000',
              securityDeposit: '100000',
              ownerName: 'Aman',
              phoneNumber: '9876543210',
            ),
            currentListing: null,
            tenantLeads: const <TenantLeadPreview>[
              TenantLeadPreview(
                name: 'Aman',
                phone: '+91-7XX21-XXXX',
                requirementText: 'Tenants Looking for 1bhk in HSR',
              ),
              TenantLeadPreview(
                name: 'Ritika',
                phone: '+91-9XX87-XXXX',
                requirementText: 'Tenants Looking for 1bhk in HSR',
              ),
            ],
            freeCredits: 5,
            isEditing: false,
          ),
        ) {
    final seededSummary = PropertySummary.fromDraft(state.draft);
    emit(state.copyWith(currentListing: seededSummary));
  }

  static const int totalSteps = 6;
  static const List<String> propertyTypes = <String>[
    'Individual House',
    'Stand Alone Building',
    'Flat in a Gated Society',
  ];
  static const List<String> bhkOptions = <String>['1 RK', '1 bhk', '2 bhk', '3 bhk'];
  static const List<String> furnishingOptions = <String>[
    'Fully',
    'Semi',
    'Unfurnished',
  ];
  static const List<String> amenitiesOptions = <String>[
    'Modular Kitchen',
    'Fridge',
    'Sofa',
    'Wardrobe',
    'Bed',
    'Dinning Table',
    'Power Backup',
    'Washing Machine',
    'Geyser',
    'Wifi',
    'Study Table',
    'Gas Pipeline',
    'Lift',
  ];
  static const List<String> parkingOptions = <String>['2W', '4W', 'Both'];
  static const List<String> localityOptions = <String>[
    'BTM Layout',
    'HSR Layout',
    'Bellandur',
    'Marathahalli',
  ];
  static const List<String> keywordOptions = <String>[
    'Near Metro',
    'ITPL',
    'RMZ Tech Park',
    'Embassy Tech Village',
    'Road Facing',
    'Manyata',
    'Bachelor Allowed',
    'Pet Friendly',
  ];

  bool canProceedFromStep(int step) {
    final draft = state.draft;
    switch (step) {
      case 0:
        return draft.propertyType != null;
      case 1:
        return draft.bhkType != null &&
            draft.furnishing != null &&
            draft.parking != null;
      case 2:
        return draft.imagePaths.isNotEmpty && draft.keywords.isNotEmpty;
      case 3:
        final rent = int.tryParse(draft.monthlyRent);
        final deposit = int.tryParse(draft.securityDeposit);
        final hasMoveIn = draft.moveInImmediately || draft.moveInDate != null;
        return rent != null && deposit != null && hasMoveIn;
      case 4:
        return draft.flatAddress.trim().isNotEmpty &&
            draft.streetArea.trim().isNotEmpty &&
            draft.ownerDocName.trim().isNotEmpty;
      case 5:
        return draft.ownerName.trim().isNotEmpty &&
            draft.phoneNumber.trim().length >= 10;
      default:
        return false;
    }
  }

  void startNewListing() {
    emit(
      state.copyWith(
        currentStep: 0,
        draft: PropertyListingDraft.initial(),
        isEditing: false,
      ),
    );
  }

  void startEditingListing() {
    if (state.currentListing != null) {
      emit(
        state.copyWith(
          currentStep: 0,
          draft: state.currentListing!.draft,
          isEditing: true,
        ),
      );
    }
  }

  void setStep(int step) {
    emit(state.copyWith(currentStep: step.clamp(0, totalSteps - 1)));
  }

  void nextStep() {
    if (!canProceedFromStep(state.currentStep)) {
      return;
    }
    emit(state.copyWith(currentStep: (state.currentStep + 1).clamp(0, totalSteps - 1)));
  }

  void previousStep() {
    emit(state.copyWith(currentStep: (state.currentStep - 1).clamp(0, totalSteps - 1)));
  }

  void updatePropertyType(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(propertyType: value)));
  }

  void updateBhkType(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(bhkType: value)));
  }

  void updateFurnishing(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(furnishing: value)));
  }

  void updateParking(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(parking: value)));
  }

  void toggleAmenity(String amenity) {
    final updated = Set<String>.from(state.draft.amenities);
    if (updated.contains(amenity)) {
      updated.remove(amenity);
    } else {
      updated.add(amenity);
    }
    emit(state.copyWith(draft: state.draft.copyWith(amenities: updated)));
  }

  void toggleKeyword(String keyword) {
    final updated = Set<String>.from(state.draft.keywords);
    if (updated.contains(keyword)) {
      updated.remove(keyword);
    } else {
      updated.add(keyword);
    }
    emit(state.copyWith(draft: state.draft.copyWith(keywords: updated)));
  }

  void setCustomKeywordInput(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(customKeywordInput: value)));
  }

  void addCustomKeyword() {
    final keyword = state.draft.customKeywordInput.trim();
    if (keyword.isEmpty) {
      return;
    }
    final updated = Set<String>.from(state.draft.keywords)..add(keyword);
    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          keywords: updated,
          customKeywordInput: '',
        ),
      ),
    );
  }

  void removeKeyword(String keyword) {
    final updated = Set<String>.from(state.draft.keywords)..remove(keyword);
    emit(state.copyWith(draft: state.draft.copyWith(keywords: updated)));
  }

  void addSampleImage() {
    final updated = List<String>.from(state.draft.imagePaths)
      ..add('assets/auth/temp_image.png');
    emit(state.copyWith(draft: state.draft.copyWith(imagePaths: updated)));
  }

  void removeImageAt(int index) {
    final updated = List<String>.from(state.draft.imagePaths);
    if (index < 0 || index >= updated.length) {
      return;
    }
    updated.removeAt(index);
    if (updated.isEmpty) {
      updated.add('assets/auth/temp_image.png');
    }
    final cover = state.draft.coverImageIndex >= updated.length ? 0 : state.draft.coverImageIndex;
    emit(
      state.copyWith(
        draft: state.draft.copyWith(imagePaths: updated, coverImageIndex: cover),
      ),
    );
  }

  void setCoverImage(int index) {
    emit(state.copyWith(draft: state.draft.copyWith(coverImageIndex: index)));
  }

  void updatePropertySize(double value) {
    emit(state.copyWith(draft: state.draft.copyWith(propertySize: value)));
  }

  void updateMonthlyRent(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(monthlyRent: value)));
  }

  void updateSecurityDeposit(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(securityDeposit: value)));
  }

  void updateMoveInDate(DateTime value) {
    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          moveInDate: value,
          moveInImmediately: false,
        ),
      ),
    );
  }

  void setMoveInImmediately(bool value) {
    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          moveInImmediately: value,
          clearMoveInDate: value,
        ),
      ),
    );
  }

  void updateSearchArea(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(searchArea: value)));
  }

  void updateLocality(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(selectedLocality: value)));
  }

  void updateFlatAddress(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(flatAddress: value)));
  }

  void updateStreetArea(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(streetArea: value)));
  }

  void updateLandmark(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(landmark: value)));
  }

  void updateGoogleMapsLink(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(googleMapsLink: value)));
  }

  void updateOwnerDocName(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(ownerDocName: value)));
  }

  void updateEmployeeCode(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(employeeCode: value)));
  }

  void updateOwnerName(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(ownerName: value)));
  }

  void updatePhoneNumber(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(phoneNumber: value)));
  }

  bool submitListing() {
    if (!canProceedFromStep(5)) {
      return false;
    }
    emit(
      state.copyWith(
        currentListing: PropertySummary.fromDraft(state.draft),
        currentStep: 0,
        isEditing: false,
      ),
    );
    return true;
  }
}
