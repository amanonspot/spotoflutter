import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'dart:io';

import 'package:image_cropper/image_cropper.dart';
import 'package:spoto/utils/theme.dart';

enum MediaType { image, video }

class Media {
  final MediaType type;
  final File file;

  Media({required this.type, required this.file});
}

class ImageVideoPickerScreen extends StatefulWidget {
  final Function(List<Media>) onMediaSelected;

  const ImageVideoPickerScreen({super.key, required this.onMediaSelected});

  @override
  _ImageVideoPickerScreenState createState() => _ImageVideoPickerScreenState();
}

class _ImageVideoPickerScreenState extends State<ImageVideoPickerScreen> {
  List<Media> _selectedMedia = [];

  Future<void> pickMedia(BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.media,
    );

    if (result != null) {
      List<Media> selectedMedia = result.files.map((file) {
        final isImage = file.extension == 'jpg' ||
            file.extension == 'jpeg' ||
            file.extension == 'png';
        return Media(
          type: isImage ? MediaType.image : MediaType.video,
          file: File(file.path!),
        );
      }).toList();

      // Process each selected media (crop images or resize videos)
      for (var media in selectedMedia) {
        if (media.type == MediaType.image) {
          File? croppedFile = await _cropImage(media.file);
          if (croppedFile != null) {
            _selectedMedia.add(Media(type: MediaType.image, file: croppedFile));
          }
        } else if (media.type == MediaType.video) {
          File? resizedFile = await _resizeVideo(media.file);
          if (resizedFile != null) {
            _selectedMedia.add(Media(type: MediaType.video, file: resizedFile));
          }
        }
      }

      widget.onMediaSelected(_selectedMedia);
      Navigator.of(context).pop();
    }
  }

  Future<File?> _cropImage(File imageFile) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      aspectRatio: const CropAspectRatio(ratioX: 4, ratioY: 5),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.black,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: true,
          hideBottomControls: true,
        ),
        IOSUiSettings(
          title: 'Crop Image',
        ),
      ],
    );

    if (croppedFile != null) {
      return File(croppedFile.path);
    }
    return null;
  }

  Future<File?> _resizeVideo(File videoFile) async {
    // Implement your video resizing logic here using ffmpeg or similar package.
    // For now, we'll just return the original file as a placeholder.
    return videoFile;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pick Images or Videos')),
      body: Center(
        child: Container(
          width: 345,
          height: (345 * 1350) / 1080, // Maintain 4:5 aspect ratio
          decoration: BoxDecoration(
            color: Colors.black,
            border: Border.all(color: Colors.grey),
          ),
          child: Center(
            child: Text('Display selected media here',
                style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => pickMedia(context),
        child: Icon(Icons.add),
      ),
    );
  }
}
