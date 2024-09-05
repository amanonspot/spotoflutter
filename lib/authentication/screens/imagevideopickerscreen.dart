import 'package:flutter/material.dart';
import 'dart:io';

import 'package:image_picker/image_picker.dart';

enum MediaType { image, video }

class Media {
  final MediaType type;
  final File file;

  Media({
    required this.type,
    required this.file,
  });
}

class ImageVideoPickerScreen extends StatelessWidget {
  final Function(Media) onMediaSelected;

  const ImageVideoPickerScreen({super.key, required this.onMediaSelected});

  Future<void> pickMedia(BuildContext context) async {
    final ImagePicker picker = ImagePicker();

    // Show a dialog to select image or video
    final MediaType? mediaType = await showDialog<MediaType>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Pick Media Type'),
          content: Text('Select whether you want to pick an image or a video.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(MediaType.image),
              child: Text('Image'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(MediaType.video),
              child: Text('Video'),
            ),
          ],
        );
      },
    );

    if (mediaType != null) {
      XFile? pickedFile;

      if (mediaType == MediaType.image) {
        pickedFile = await picker.pickImage(source: ImageSource.gallery);
      } else if (mediaType == MediaType.video) {
        pickedFile = await picker.pickVideo(source: ImageSource.gallery);
      }

      if (pickedFile != null) {
        onMediaSelected(Media(
          type: mediaType,
          file: File(pickedFile.path),
        ));
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pick an Image or Video')),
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
