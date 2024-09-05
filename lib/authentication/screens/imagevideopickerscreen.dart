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

class ImageVideoPickerScreen extends StatelessWidget {
  final Function(List<Media>) onMediaSelected;

  const ImageVideoPickerScreen({super.key, required this.onMediaSelected});

  Future<void> pickMedia(BuildContext context) async {
    // Open the gallery to pick multiple images or videos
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

      onMediaSelected(selectedMedia);
      Navigator.of(context)
          .pop(); // Return to the previous screen after picking
    }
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

class MediaResizingScreen extends StatefulWidget {
  final List<Media> mediaList;
  final Function(List<Media>) onMediaResized;

  const MediaResizingScreen({
    Key? key,
    required this.mediaList,
    required this.onMediaResized,
  }) : super(key: key);

  @override
  _MediaResizingScreenState createState() => _MediaResizingScreenState();
}

class _MediaResizingScreenState extends State<MediaResizingScreen> {
  final List<Media> _processedMediaList = [];

  @override
  void initState() {
    super.initState();
    _processedMediaList.addAll(widget.mediaList);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Resize Media')),
      body: ListView.builder(
        itemCount: widget.mediaList.length,
        itemBuilder: (context, index) {
          final media = widget.mediaList[index];
          return Container(
            margin: EdgeInsets.all(8.0),
            child: media.type == MediaType.image
                ? CropperWidget(
                    media: media,
                    onCropped: (croppedFile) {
                      setState(() {
                        _processedMediaList[index] = Media(
                          type: MediaType.image,
                          file: croppedFile,
                        );
                      });
                    },
                  )
                : VideoResizerWidget(
                    media: media,
                    onResized: (resizedFile) {
                      setState(() {
                        _processedMediaList[index] = Media(
                          type: MediaType.video,
                          file: resizedFile,
                        );
                      });
                    },
                  ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          widget.onMediaResized(_processedMediaList);
          Navigator.of(context).pop();
        },
        child: Icon(Icons.check),
      ),
    );
  }
}

class CropperWidget extends StatefulWidget {
  final Media media;
  final Function(File) onCropped;

  const CropperWidget({
    Key? key,
    required this.media,
    required this.onCropped,
  }) : super(key: key);

  @override
  _CropperWidgetState createState() => _CropperWidgetState();
}

class _CropperWidgetState extends State<CropperWidget> {
  File? _croppedFile;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _croppedFile != null
            ? Image.file(_croppedFile!)
            : Image.file(widget.media.file),
        ElevatedButton(
          onPressed: () async {
            final croppedFile = await ImageCropper().cropImage(
              sourcePath: widget.media.file.path,
              aspectRatio: const CropAspectRatio(ratioX: 4, ratioY: 5),
              uiSettings: [
                AndroidUiSettings(
                    toolbarTitle: 'Crop Image',
                    toolbarColor: Colors.black,
                    toolbarWidgetColor: Colors.white,
                    initAspectRatio: CropAspectRatioPreset.original,
                    lockAspectRatio: true,
                    hideBottomControls: true),
                IOSUiSettings(
                  title: 'Crop Image',
                ),
              ],
            );

            if (croppedFile != null) {
              setState(() {
                _croppedFile = File(croppedFile.path);
                widget.onCropped(_croppedFile!);
              });
            }
          },
          child: Text('Crop Image'),
        ),
      ],
    );
  }
}

class VideoResizerWidget extends StatefulWidget {
  final Media media;
  final Function(File) onResized;

  const VideoResizerWidget({
    Key? key,
    required this.media,
    required this.onResized,
  }) : super(key: key);

  @override
  _VideoResizerWidgetState createState() => _VideoResizerWidgetState();
}

class _VideoResizerWidgetState extends State<VideoResizerWidget> {
  File? _resizedFile;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _resizedFile != null
            ? Text('Video resized')
            : Text('Video resizing not implemented yet'),
        ElevatedButton(
          onPressed: () {
            // Implement your video resizing logic here using ffmpeg or similar package.
            // Once resized, call widget.onResized(resizedFile);
          },
          child: Text('Resize Video'),
        ),
      ],
    );
  }
}
