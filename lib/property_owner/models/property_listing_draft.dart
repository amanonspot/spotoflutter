import 'property_media_item.dart';

class PropertyListingDraft {
  const PropertyListingDraft({
    this.propertyType,
    this.bhkType,
    this.furnishing,
    this.parking,
    this.amenities = const <String>{},
    this.keywords = const <String>{},
    this.customKeywordInput = '',
    this.mediaItems = const <PropertyMediaItem>[],
    this.coverImageIndex = 0,
    this.propertySize = 1200,
    this.monthlyRent = '',
    this.securityDeposit = '',
    this.moveInDate,
    this.moveInImmediately = false,
    this.searchArea = '',
    this.selectedLocality = 'HSR Layout',
    this.flatAddress = '',
    this.streetArea = '',
    this.landmark = '',
    this.googleMapsLink = '',
    this.ownerDocName = '',
    this.ownerDocPath = '',
    this.employeeCode = '',
    this.ownerName = '',
    this.phoneNumber = '',
  });

  final String? propertyType;
  final String? bhkType;
  final String? furnishing;
  final String? parking;
  final Set<String> amenities;
  final Set<String> keywords;
  final String customKeywordInput;
  final List<PropertyMediaItem> mediaItems;
  final int coverImageIndex;
  final double propertySize;
  final String monthlyRent;
  final String securityDeposit;
  final DateTime? moveInDate;
  final bool moveInImmediately;
  final String searchArea;
  final String selectedLocality;
  final String flatAddress;
  final String streetArea;
  final String landmark;
  final String googleMapsLink;
  final String ownerDocName;
  final String ownerDocPath;
  final String employeeCode;
  final String ownerName;
  final String phoneNumber;

  factory PropertyListingDraft.initial() {
    return const PropertyListingDraft(
      amenities: <String>{'Wardrobe', 'Bed', 'Wifi'},
      keywords: <String>{'Near Metro', 'ITPL', 'Road Facing'},
      selectedLocality: 'HSR Layout',
    );
  }

  PropertyListingDraft copyWith({
    String? propertyType,
    String? bhkType,
    String? furnishing,
    String? parking,
    Set<String>? amenities,
    Set<String>? keywords,
    String? customKeywordInput,
    List<PropertyMediaItem>? mediaItems,
    int? coverImageIndex,
    double? propertySize,
    String? monthlyRent,
    String? securityDeposit,
    DateTime? moveInDate,
    bool clearMoveInDate = false,
    bool? moveInImmediately,
    String? searchArea,
    String? selectedLocality,
    String? flatAddress,
    String? streetArea,
    String? landmark,
    String? googleMapsLink,
    String? ownerDocName,
    String? ownerDocPath,
    String? employeeCode,
    String? ownerName,
    String? phoneNumber,
  }) {
    return PropertyListingDraft(
      propertyType: propertyType ?? this.propertyType,
      bhkType: bhkType ?? this.bhkType,
      furnishing: furnishing ?? this.furnishing,
      parking: parking ?? this.parking,
      amenities: amenities ?? this.amenities,
      keywords: keywords ?? this.keywords,
      customKeywordInput: customKeywordInput ?? this.customKeywordInput,
      mediaItems: mediaItems ?? this.mediaItems,
      coverImageIndex: coverImageIndex ?? this.coverImageIndex,
      propertySize: propertySize ?? this.propertySize,
      monthlyRent: monthlyRent ?? this.monthlyRent,
      securityDeposit: securityDeposit ?? this.securityDeposit,
      moveInDate: clearMoveInDate ? null : (moveInDate ?? this.moveInDate),
      moveInImmediately: moveInImmediately ?? this.moveInImmediately,
      searchArea: searchArea ?? this.searchArea,
      selectedLocality: selectedLocality ?? this.selectedLocality,
      flatAddress: flatAddress ?? this.flatAddress,
      streetArea: streetArea ?? this.streetArea,
      landmark: landmark ?? this.landmark,
      googleMapsLink: googleMapsLink ?? this.googleMapsLink,
      ownerDocName: ownerDocName ?? this.ownerDocName,
      ownerDocPath: ownerDocPath ?? this.ownerDocPath,
      employeeCode: employeeCode ?? this.employeeCode,
      ownerName: ownerName ?? this.ownerName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }
}
