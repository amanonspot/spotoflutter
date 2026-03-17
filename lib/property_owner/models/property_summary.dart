import 'property_listing_draft.dart';

class PropertySummary {
  const PropertySummary({
    required this.title,
    required this.locality,
    required this.rentPerMonth,
    required this.deposit,
    required this.imagePath,
    required this.propertyType,
    required this.statusText,
    required this.draft,
  });

  final String title;
  final String locality;
  final String rentPerMonth;
  final String deposit;
  final String imagePath;
  final String propertyType;
  final String statusText;
  final PropertyListingDraft draft;

  factory PropertySummary.fromDraft(PropertyListingDraft draft) {
    final bhk = draft.bhkType ?? '1 bhk';
    final furnishing = draft.furnishing?.toLowerCase() ?? 'fully furnished';
    final locality = draft.selectedLocality.isEmpty
        ? 'HSR Layout'
        : draft.selectedLocality;
    return PropertySummary(
      title: '$bhk $furnishing in $locality, BLR',
      locality: locality,
      rentPerMonth: draft.monthlyRent.isEmpty ? '20000' : draft.monthlyRent,
      deposit:
          draft.securityDeposit.isEmpty ? '100000' : draft.securityDeposit,
      imagePath: draft.imagePaths[draft.coverImageIndex],
      propertyType: draft.propertyType ?? 'Flat in a Gated Society',
      statusText: 'Property is under Review',
      draft: draft,
    );
  }
}
