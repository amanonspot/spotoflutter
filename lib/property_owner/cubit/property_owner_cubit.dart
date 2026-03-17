import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/security/action_throttle.dart';
import '../models/property_listing_draft.dart';
import '../models/property_media_item.dart';
import '../models/property_summary.dart';
import '../models/tenant_lead_preview.dart';
import '../services/property_document_picker.dart';
import '../services/property_media_picker.dart';

enum OwnerFlowLoadingState { skeleton, loading, loaded }

enum TenantLeadUnlockStatus { locked, unlocking, unlocked }

class MediaPickResult {
  const MediaPickResult({
    required this.addedCount,
    this.message,
  });

  final int addedCount;
  final String? message;
}

class DocumentPickResult {
  const DocumentPickResult({
    required this.picked,
    this.message,
  });

  final bool picked;
  final String? message;
}

class TenantLeadUnlockState {
  const TenantLeadUnlockState({
    required this.status,
    this.revealedPhone = '',
  });

  final TenantLeadUnlockStatus status;
  final String revealedPhone;

  TenantLeadUnlockState copyWith({
    TenantLeadUnlockStatus? status,
    String? revealedPhone,
  }) {
    return TenantLeadUnlockState(
      status: status ?? this.status,
      revealedPhone: revealedPhone ?? this.revealedPhone,
    );
  }
}

class PropertyOwnerState {
  const PropertyOwnerState({
    required this.currentStep,
    required this.draft,
    required this.currentListing,
    required this.tenantLeads,
    required this.leadUnlockStates,
    required this.loadingState,
    required this.freeCredits,
    required this.isEditing,
    required this.ownerOtpSent,
    required this.ownerOtpVerified,
    required this.ownerOtpInput,
    required this.ownerOtpResendSeconds,
    this.securityHint,
  });

  final int currentStep;
  final PropertyListingDraft draft;
  final PropertySummary? currentListing;
  final List<TenantLeadPreview> tenantLeads;
  final Map<String, TenantLeadUnlockState> leadUnlockStates;
  final OwnerFlowLoadingState loadingState;
  final int freeCredits;
  final bool isEditing;
  final bool ownerOtpSent;
  final bool ownerOtpVerified;
  final String ownerOtpInput;
  final int ownerOtpResendSeconds;
  final String? securityHint;

  int get listingCount => currentListing == null ? 0 : 1;

  PropertyOwnerState copyWith({
    int? currentStep,
    PropertyListingDraft? draft,
    PropertySummary? currentListing,
    bool clearCurrentListing = false,
    List<TenantLeadPreview>? tenantLeads,
    Map<String, TenantLeadUnlockState>? leadUnlockStates,
    OwnerFlowLoadingState? loadingState,
    int? freeCredits,
    bool? isEditing,
    bool? ownerOtpSent,
    bool? ownerOtpVerified,
    String? ownerOtpInput,
    int? ownerOtpResendSeconds,
    String? securityHint,
    bool clearSecurityHint = false,
  }) {
    return PropertyOwnerState(
      currentStep: currentStep ?? this.currentStep,
      draft: draft ?? this.draft,
      currentListing:
          clearCurrentListing ? null : (currentListing ?? this.currentListing),
      tenantLeads: tenantLeads ?? this.tenantLeads,
      leadUnlockStates: leadUnlockStates ?? this.leadUnlockStates,
      loadingState: loadingState ?? this.loadingState,
      freeCredits: freeCredits ?? this.freeCredits,
      isEditing: isEditing ?? this.isEditing,
      ownerOtpSent: ownerOtpSent ?? this.ownerOtpSent,
      ownerOtpVerified: ownerOtpVerified ?? this.ownerOtpVerified,
      ownerOtpInput: ownerOtpInput ?? this.ownerOtpInput,
      ownerOtpResendSeconds: ownerOtpResendSeconds ?? this.ownerOtpResendSeconds,
      securityHint: clearSecurityHint ? null : (securityHint ?? this.securityHint),
    );
  }
}

class PropertyOwnerCubit extends Cubit<PropertyOwnerState> {
  PropertyOwnerCubit({
    ActionThrottle? unlockThrottle,
    PropertyMediaPicker? mediaPicker,
    PropertyDocumentPicker? documentPicker,
  })  : _unlockThrottle =
            unlockThrottle ??
                ActionThrottle(
                  cooldown: const Duration(seconds: 2),
                  maxAttempts: 8,
                  attemptWindow: const Duration(minutes: 2),
                ),
        _mediaPicker = mediaPicker ?? ImagePickerPropertyMediaPicker(),
        _documentPicker = documentPicker ?? DefaultPropertyDocumentPicker(),
        super(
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
              mediaItems: const <PropertyMediaItem>[
                PropertyMediaItem(
                  id: 'seed_cover',
                  path: 'assets/auth/temp_image.png',
                  source: PropertyMediaSource.asset,
                ),
              ],
            ),
            currentListing: null,
            tenantLeads: const <TenantLeadPreview>[
              TenantLeadPreview(
                id: 'lead_aman',
                name: 'Aman',
                phone: '+91-7003220551',
                whatsAppNumber: '+917003220551',
                requirementText: 'Tenants Looking for 1bhk in HSR',
              ),
              TenantLeadPreview(
                id: 'lead_ritika',
                name: 'Ritika',
                phone: '+91-9558712048',
                whatsAppNumber: '+919558712048',
                requirementText: 'Tenants Looking for 1bhk in HSR',
              ),
            ],
            leadUnlockStates: const <String, TenantLeadUnlockState>{
              'lead_aman':
                  TenantLeadUnlockState(status: TenantLeadUnlockStatus.locked),
              'lead_ritika':
                  TenantLeadUnlockState(status: TenantLeadUnlockStatus.locked),
            },
            loadingState: OwnerFlowLoadingState.skeleton,
            freeCredits: 5,
            isEditing: false,
            ownerOtpSent: false,
            ownerOtpVerified: false,
            ownerOtpInput: '',
            ownerOtpResendSeconds: 0,
          ),
        ) {
    final seededSummary = PropertySummary.fromDraft(state.draft);
    emit(state.copyWith(currentListing: seededSummary));
    unawaited(_finishInitialLoad());
  }

  final ActionThrottle _unlockThrottle;
  final PropertyMediaPicker _mediaPicker;
  final PropertyDocumentPicker _documentPicker;
  Timer? _ownerOtpTimer;

  static const int totalSteps = 6;
  static const int maxMediaCount = 12;
  static const List<String> propertyTypes = <String>[
    'Individual House',
    'Stand Alone Building',
    'Flat in a Gated Society',
  ];
  static const List<String> bhkOptions = <String>[
    '1 RK',
    '1 bhk',
    '2 bhk',
    '3 bhk'
  ];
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

  Future<void> _finishInitialLoad() async {
    emit(state.copyWith(loadingState: OwnerFlowLoadingState.loading));
    await Future<void>.delayed(const Duration(milliseconds: 380));
    emit(state.copyWith(loadingState: OwnerFlowLoadingState.loaded));
  }

  @override
  Future<void> close() {
    _ownerOtpTimer?.cancel();
    return super.close();
  }

  String maskedOwnerPhone() {
    final digitsOnly = state.draft.phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitsOnly.length < 10) {
      return '+91-${state.draft.phoneNumber}';
    }
    final lastTen = digitsOnly.substring(digitsOnly.length - 10);
    return '+91-${lastTen.substring(0, 2)}XXXXXX${lastTen.substring(8)}';
  }

  void _startOwnerOtpTimer() {
    _ownerOtpTimer?.cancel();
    _ownerOtpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.ownerOtpResendSeconds <= 1) {
        timer.cancel();
        emit(state.copyWith(ownerOtpResendSeconds: 0));
        return;
      }
      emit(
        state.copyWith(
          ownerOtpResendSeconds: state.ownerOtpResendSeconds - 1,
        ),
      );
    });
  }

  bool requestOwnerOtp() {
    final hasContact = state.draft.ownerName.trim().isNotEmpty &&
        state.draft.phoneNumber.trim().length >= 10;
    if (!hasContact) {
      emit(state.copyWith(securityHint: 'Enter valid owner name and phone number.'));
      return false;
    }
    emit(
      state.copyWith(
        ownerOtpSent: true,
        ownerOtpVerified: false,
        ownerOtpInput: '',
        ownerOtpResendSeconds: 30,
        clearSecurityHint: true,
      ),
    );
    _startOwnerOtpTimer();
    return true;
  }

  void updateOwnerOtpInput(String value) {
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
    final sanitized = digits.length <= 4 ? digits : digits.substring(0, 4);
    emit(state.copyWith(ownerOtpInput: sanitized, clearSecurityHint: true));
  }

  bool verifyOwnerOtp() {
    if (state.ownerOtpInput.length < 4) {
      emit(state.copyWith(securityHint: 'Please enter the 4-digit OTP.'));
      return false;
    }
    final matched = state.ownerOtpInput.length == 4;
    if (!matched) {
      emit(state.copyWith(securityHint: 'Invalid OTP. Please try again.'));
      return false;
    }
    _ownerOtpTimer?.cancel();
    emit(
      state.copyWith(
        ownerOtpVerified: true,
        ownerOtpResendSeconds: 0,
        clearSecurityHint: true,
      ),
    );
    return true;
  }

  bool resendOwnerOtp() {
    if (state.ownerOtpResendSeconds > 0) {
      return false;
    }
    emit(
      state.copyWith(
        ownerOtpInput: '',
        ownerOtpSent: true,
        ownerOtpVerified: false,
        ownerOtpResendSeconds: 30,
        securityHint: 'A new OTP has been sent.',
      ),
    );
    _startOwnerOtpTimer();
    return true;
  }

  void clearSecurityHint() {
    emit(state.copyWith(clearSecurityHint: true));
  }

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
        return draft.mediaItems.isNotEmpty && draft.keywords.isNotEmpty;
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
        final hasContact = draft.ownerName.trim().isNotEmpty &&
            draft.phoneNumber.trim().length >= 10;
        if (!state.ownerOtpSent) {
          return hasContact;
        }
        if (!state.ownerOtpVerified) {
          return state.ownerOtpInput.length == 4;
        }
        return hasContact;
      default:
        return false;
    }
  }

  bool canUnlockLead(String leadId) {
    final leadState =
        state.leadUnlockStates[leadId] ??
        const TenantLeadUnlockState(status: TenantLeadUnlockStatus.locked);
    return state.freeCredits > 0 && leadState.status == TenantLeadUnlockStatus.locked;
  }

  TenantLeadUnlockState leadUnlockState(String leadId) {
    return state.leadUnlockStates[leadId] ??
        const TenantLeadUnlockState(status: TenantLeadUnlockStatus.locked);
  }

  Future<bool> unlockLead(String leadId) async {
    final currentLeadState = leadUnlockState(leadId);
    if (currentLeadState.status != TenantLeadUnlockStatus.locked) {
      return false;
    }
    if (state.freeCredits <= 0) {
      emit(state.copyWith(securityHint: 'No free credits left to unlock.'));
      return false;
    }

    final throttle = _unlockThrottle.registerAction('lead_unlock_$leadId');
    if (!throttle.allowed) {
      final message = throttle.blockType == ThrottleBlockType.lockout
          ? 'Too many unlock attempts. Please wait.'
          : 'Please wait ${throttle.retryAfter.inSeconds}s before next unlock.';
      emit(state.copyWith(securityHint: message));
      return false;
    }

    final inProgress = Map<String, TenantLeadUnlockState>.from(state.leadUnlockStates);
    inProgress[leadId] = currentLeadState.copyWith(
      status: TenantLeadUnlockStatus.unlocking,
    );
    emit(
      state.copyWith(
        leadUnlockStates: inProgress,
        clearSecurityHint: true,
      ),
    );

    await Future<void>.delayed(const Duration(milliseconds: 520));

    TenantLeadPreview? lead;
    for (final entry in state.tenantLeads) {
      if (entry.id == leadId) {
        lead = entry;
        break;
      }
    }
    if (lead == null) {
      return false;
    }

    final unlocked = Map<String, TenantLeadUnlockState>.from(state.leadUnlockStates);
    unlocked[leadId] = currentLeadState.copyWith(
      status: TenantLeadUnlockStatus.unlocked,
      revealedPhone: lead.phone,
    );

    emit(
      state.copyWith(
        leadUnlockStates: unlocked,
        freeCredits: (state.freeCredits - 1).clamp(0, 999),
      ),
    );
    return true;
  }

  void startNewListing() {
    _ownerOtpTimer?.cancel();
    emit(
      state.copyWith(
        currentStep: 0,
        draft: PropertyListingDraft.initial(),
        isEditing: false,
        ownerOtpSent: false,
        ownerOtpVerified: false,
        ownerOtpInput: '',
        ownerOtpResendSeconds: 0,
        clearSecurityHint: true,
      ),
    );
  }

  void startEditingListing() {
    if (state.currentListing != null) {
      _ownerOtpTimer?.cancel();
      emit(
        state.copyWith(
          currentStep: 0,
          draft: state.currentListing!.draft,
          isEditing: true,
          ownerOtpSent: false,
          ownerOtpVerified: false,
          ownerOtpInput: '',
          ownerOtpResendSeconds: 0,
          clearSecurityHint: true,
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
    emit(state.copyWith(
        currentStep: (state.currentStep + 1).clamp(0, totalSteps - 1)));
  }

  void previousStep() {
    emit(state.copyWith(
        currentStep: (state.currentStep - 1).clamp(0, totalSteps - 1)));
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

  int addPickedImages(List<PropertyMediaItem> pickedItems) {
    if (pickedItems.isEmpty) {
      return 0;
    }
    final existing = List<PropertyMediaItem>.from(state.draft.mediaItems);
    final existingKeys =
        existing.map((item) => '${item.source.name}:${item.path}').toSet();
    var addedCount = 0;

    for (final item in pickedItems) {
      final dedupeKey = '${item.source.name}:${item.path}';
      if (existing.length >= maxMediaCount || existingKeys.contains(dedupeKey)) {
        continue;
      }
      existing.add(item);
      existingKeys.add(dedupeKey);
      addedCount += 1;
    }

    if (addedCount == 0) {
      return 0;
    }

    final nextCoverIndex = state.draft.mediaItems.isEmpty
        ? 0
        : state.draft.coverImageIndex.clamp(0, existing.length - 1);

    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          mediaItems: existing,
          coverImageIndex: nextCoverIndex,
        ),
      ),
    );
    return addedCount;
  }

  Future<MediaPickResult> pickImagesFromGallery() async {
    final remainingSlots = maxMediaCount - state.draft.mediaItems.length;
    if (remainingSlots <= 0) {
      return const MediaPickResult(
        addedCount: 0,
        message: 'You can upload up to 12 photos.',
      );
    }

    try {
      final picked = await _mediaPicker.pickGalleryImages();
      if (picked.isEmpty) {
        return const MediaPickResult(
          addedCount: 0,
          message: 'No photos selected.',
        );
      }
      final selectedWithinCap = picked.take(remainingSlots).toList();
      final addedCount = addPickedImages(selectedWithinCap);
      if (addedCount == 0) {
        return const MediaPickResult(
          addedCount: 0,
          message: 'Selected photos are already added.',
        );
      }
      if (picked.length > remainingSlots) {
        return MediaPickResult(
          addedCount: addedCount,
          message: 'Only first $remainingSlots photos were added (limit 12).',
        );
      }
      return MediaPickResult(addedCount: addedCount);
    } on PropertyMediaPickerException catch (error) {
      return MediaPickResult(addedCount: 0, message: error.message);
    }
  }

  Future<DocumentPickResult> pickOwnerDocumentFromGallery() async {
    try {
      final picked = await _documentPicker.pickFromGallery();
      if (picked == null) {
        return const DocumentPickResult(
          picked: false,
          message: 'No document selected.',
        );
      }
      emit(
        state.copyWith(
          draft: state.draft.copyWith(
            ownerDocName: picked.name,
            ownerDocPath: picked.path,
          ),
        ),
      );
      return const DocumentPickResult(
        picked: true,
        message: 'Document uploaded from gallery.',
      );
    } on PropertyDocumentPickerException catch (error) {
      return DocumentPickResult(picked: false, message: error.message);
    }
  }

  Future<DocumentPickResult> pickOwnerDocumentFromFiles() async {
    try {
      final picked = await _documentPicker.pickFromFiles();
      if (picked == null) {
        return const DocumentPickResult(
          picked: false,
          message: 'No document selected.',
        );
      }
      emit(
        state.copyWith(
          draft: state.draft.copyWith(
            ownerDocName: picked.name,
            ownerDocPath: picked.path,
          ),
        ),
      );
      return const DocumentPickResult(
        picked: true,
        message: 'Document uploaded from files.',
      );
    } on PropertyDocumentPickerException catch (error) {
      return DocumentPickResult(picked: false, message: error.message);
    }
  }

  void removeImageAt(int index) {
    final updated = List<PropertyMediaItem>.from(state.draft.mediaItems);
    if (index < 0 || index >= updated.length) {
      return;
    }
    updated.removeAt(index);

    var cover = state.draft.coverImageIndex;
    if (updated.isEmpty) {
      cover = 0;
    } else if (index < cover) {
      cover -= 1;
    } else if (cover >= updated.length) {
      cover = updated.length - 1;
    }

    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          mediaItems: updated,
          coverImageIndex: cover,
        ),
      ),
    );
  }

  void setCoverImage(int index) {
    if (index < 0 || index >= state.draft.mediaItems.length) {
      return;
    }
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
    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          ownerDocName: value,
          ownerDocPath: state.draft.ownerDocPath,
        ),
      ),
    );
  }

  void updateEmployeeCode(String value) {
    emit(state.copyWith(draft: state.draft.copyWith(employeeCode: value)));
  }

  void updateOwnerName(String value) {
    emit(
      state.copyWith(
        draft: state.draft.copyWith(ownerName: value),
        ownerOtpSent: false,
        ownerOtpVerified: false,
        ownerOtpInput: '',
        ownerOtpResendSeconds: 0,
        clearSecurityHint: true,
      ),
    );
  }

  void updatePhoneNumber(String value) {
    emit(
      state.copyWith(
        draft: state.draft.copyWith(phoneNumber: value),
        ownerOtpSent: false,
        ownerOtpVerified: false,
        ownerOtpInput: '',
        ownerOtpResendSeconds: 0,
        clearSecurityHint: true,
      ),
    );
  }

  bool submitListing() {
    if (!canProceedFromStep(5)) {
      return false;
    }
    if (!state.ownerOtpVerified) {
      emit(state.copyWith(securityHint: 'Please verify OTP before posting.'));
      return false;
    }
    emit(
      state.copyWith(
        currentListing: PropertySummary.fromDraft(state.draft),
        currentStep: 0,
        isEditing: false,
        ownerOtpSent: false,
        ownerOtpVerified: false,
        ownerOtpInput: '',
        ownerOtpResendSeconds: 0,
        clearSecurityHint: true,
      ),
    );
    return true;
  }
}
