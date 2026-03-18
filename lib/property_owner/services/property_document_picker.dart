import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class PickedOwnerDocument {
  const PickedOwnerDocument({
    required this.name,
    required this.path,
  });

  final String name;
  final String path;
}

class PropertyDocumentPickerException implements Exception {
  const PropertyDocumentPickerException(this.message);

  final String message;
}

abstract class PropertyDocumentPicker {
  Future<PickedOwnerDocument?> pickFromGallery();
  Future<PickedOwnerDocument?> pickFromFiles();
}

class DefaultPropertyDocumentPicker implements PropertyDocumentPicker {
  DefaultPropertyDocumentPicker({
    ImagePicker? imagePicker,
  }) : _imagePicker = imagePicker ?? ImagePicker();

  final ImagePicker _imagePicker;

  @override
  Future<PickedOwnerDocument?> pickFromGallery() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (image == null) {
        return null;
      }
      return PickedOwnerDocument(name: image.name, path: image.path);
    } catch (_) {
      throw const PropertyDocumentPickerException(
        'Unable to access gallery for document upload.',
      );
    }
  }

  @override
  Future<PickedOwnerDocument?> pickFromFiles() async {
    try {
      final picked = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: <String>['pdf', 'jpg', 'jpeg', 'png', 'webp'],
      );
      if (picked == null || picked.files.isEmpty) {
        return null;
      }
      final file = picked.files.first;
      final path = file.path;
      if (path == null || path.isEmpty) {
        return null;
      }
      return PickedOwnerDocument(
        name: file.name,
        path: path,
      );
    } catch (_) {
      throw const PropertyDocumentPickerException(
        'Unable to open files for document upload.',
      );
    }
  }
}
