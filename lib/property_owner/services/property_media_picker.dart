import 'package:image_picker/image_picker.dart';

import '../models/property_media_item.dart';

class PropertyMediaPickerException implements Exception {
  const PropertyMediaPickerException(this.message);

  final String message;
}

abstract class PropertyMediaPicker {
  Future<List<PropertyMediaItem>> pickGalleryImages();
}

class ImagePickerPropertyMediaPicker implements PropertyMediaPicker {
  ImagePickerPropertyMediaPicker({ImagePicker? imagePicker})
      : _imagePicker = imagePicker ?? ImagePicker();

  final ImagePicker _imagePicker;

  @override
  Future<List<PropertyMediaItem>> pickGalleryImages() async {
    try {
      final files = await _imagePicker.pickMultiImage(
        imageQuality: 85,
        maxWidth: 1440,
        maxHeight: 1920,
      );
      return files
          .map(
            (file) => PropertyMediaItem.file(
              id: '${DateTime.now().microsecondsSinceEpoch}_${file.name}',
              path: file.path,
            ),
          )
          .toList();
    } catch (_) {
      throw const PropertyMediaPickerException(
        'Unable to access photo gallery right now.',
      );
    }
  }
}
