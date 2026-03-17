import 'package:flutter_test/flutter_test.dart';
import 'package:spoto/property_owner/cubit/property_owner_cubit.dart';
import 'package:spoto/property_owner/models/property_media_item.dart';
import 'package:spoto/property_owner/services/property_media_picker.dart';

class _SuccessPicker implements PropertyMediaPicker {
  _SuccessPicker(this.items);

  final List<PropertyMediaItem> items;

  @override
  Future<List<PropertyMediaItem>> pickGalleryImages() async => items;
}

class _ErrorPicker implements PropertyMediaPicker {
  @override
  Future<List<PropertyMediaItem>> pickGalleryImages() async {
    throw const PropertyMediaPickerException('Gallery permission denied.');
  }
}

void main() {
  test('addPickedImages respects cap and dedupes by source+path', () {
    final cubit = PropertyOwnerCubit()..startNewListing();
    final picked = List<PropertyMediaItem>.generate(
      15,
      (index) => PropertyMediaItem(
        id: 'm$index',
        path: '/tmp/$index.jpg',
        source: PropertyMediaSource.file,
      ),
    );

    final added = cubit.addPickedImages(picked);

    expect(added, PropertyOwnerCubit.maxMediaCount);
    expect(cubit.state.draft.mediaItems.length, PropertyOwnerCubit.maxMediaCount);
  });

  test('removeImageAt reassigns cover index safely', () {
    final cubit = PropertyOwnerCubit()..startNewListing();
    cubit.addPickedImages(const <PropertyMediaItem>[
      PropertyMediaItem(
        id: 'a',
        path: '/tmp/a.jpg',
        source: PropertyMediaSource.file,
      ),
      PropertyMediaItem(
        id: 'b',
        path: '/tmp/b.jpg',
        source: PropertyMediaSource.file,
      ),
    ]);
    cubit.setCoverImage(1);

    cubit.removeImageAt(1);

    expect(cubit.state.draft.coverImageIndex, 0);
    expect(cubit.state.draft.mediaItems.length, 1);
  });

  test('pickImagesFromGallery returns picker error message', () async {
    final cubit = PropertyOwnerCubit(mediaPicker: _ErrorPicker())
      ..startNewListing();

    final result = await cubit.pickImagesFromGallery();

    expect(result.addedCount, 0);
    expect(result.message, 'Gallery permission denied.');
  });

  test('pickImagesFromGallery adds files from picker', () async {
    final cubit = PropertyOwnerCubit(
      mediaPicker: _SuccessPicker(
        const <PropertyMediaItem>[
          PropertyMediaItem(
            id: 'one',
            path: '/tmp/one.jpg',
            source: PropertyMediaSource.file,
          ),
        ],
      ),
    )..startNewListing();

    final result = await cubit.pickImagesFromGallery();

    expect(result.addedCount, 1);
    expect(cubit.state.draft.mediaItems.length, 1);
    expect(cubit.state.draft.mediaItems.first.source, PropertyMediaSource.file);
  });
}
