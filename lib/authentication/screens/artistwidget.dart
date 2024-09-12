import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../utils/theme.dart';

class ArtistCarousel extends StatefulWidget {
  const ArtistCarousel({super.key});

  @override
  State<ArtistCarousel> createState() => _ArtistCarouselState();
}

class _ArtistCarouselState extends State<ArtistCarousel> {
  List<Artist> artists = [];

  void _showArtistDialog({Artist? artist, int? index}) {
    TextEditingController fullNameController =
        TextEditingController(text: artist?.fullName ?? '');
    TextEditingController artistDetailsController =
        TextEditingController(text: artist?.artistDetails ?? '');
    String profilePhoto = artist?.profilePhoto ?? '';

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF060606),
              content: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 35.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Artist details',
                      style: CustomTheme.theme.textTheme.headlineMedium
                          ?.copyWith(
                              color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                    ),
                    SizedBox(height: 24.h),
                    GestureDetector(
                      onTap: () async {
                        final ImagePicker _picker = ImagePicker();
                        final XFile? image = await _picker.pickImage(
                            source: ImageSource.gallery);
                        if (image != null) {
                          setState(() {
                            profilePhoto = image.path; // Update the photo path
                          });
                        }
                      },
                      child: Container(
                        height: 84.h,
                        width: 345.w,
                        decoration: profilePhoto.isEmpty
                            ? BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.r)),
                                color:
                                    const Color(0xFFFFFFFF).withOpacity(0.04),
                                border: Border.all(
                                  color: const Color(0xFF373737),
                                  width: 1,
                                ),
                              )
                            : const BoxDecoration(),
                        child: profilePhoto.isEmpty
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(
                                    Icons.add,
                                    size: 60,
                                    color: const Color(0xFFF7F7F7)
                                        .withOpacity(0.80),
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Add Profile Photo',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                color: const Color(0xFFF7F7F7)
                                                    .withOpacity(0.80)),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        'Best fit 110 X 110 (1:1) Square',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                                color: const Color(0xFFC1C1C1)),
                                      )
                                    ],
                                  ),
                                  SizedBox(width: 40),
                                ],
                              )
                            : Center(
                                child: CircleAvatar(
                                  radius: 42.r, // Adjust radius as needed
                                  backgroundImage:
                                      FileImage(File(profilePhoto)),
                                ),
                              ),
                      ),
                    ),
                    TextField(
                      controller: fullNameController,
                      decoration: InputDecoration(labelText: 'Full Name'),
                    ),
                    TextField(
                      controller: artistDetailsController,
                      decoration: InputDecoration(labelText: 'Artist Details'),
                      maxLines: 3,
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    // Add or edit artist data in the main widget's state
                    setState(() {
                      if (index != null) {
                        artists[index] = Artist(
                          profilePhoto: profilePhoto,
                          fullName: fullNameController.text,
                          artistDetails: artistDetailsController.text,
                        );
                      } else {
                        artists.add(
                          Artist(
                            profilePhoto: profilePhoto,
                            fullName: fullNameController.text,
                            artistDetails: artistDetailsController.text,
                          ),
                        );
                      }
                    });
                    Navigator.of(context).pop(); // Close the dialog
                  },
                  child: Text('Save'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.transparent,
          height: 100.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: artists.length + 1, // +1 for the "Add Artist" card
            itemBuilder: (context, index) {
              if (index == 0) {
                // "Add Artist" Card
                return artists.isEmpty
                    ? GestureDetector(
                        onTap: () => _showArtistDialog(),
                        child: CircleAvatar(
                          radius: 200.r,
                          child: Center(child: Text('Add Artist')),
                        ),
                      )
                    : const SizedBox.shrink();
              } else {
                // Artist Card
                final artist = artists[
                    index - 1]; // Adjust index because of "Add Artist" card
                return GestureDetector(
                  onTap: () =>
                      _showArtistDialog(artist: artist, index: index - 1),
                  child: Padding(
                    padding: EdgeInsets.only(right: 32.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundImage: FileImage(File(artist.profilePhoto)),
                          radius: 30.r,
                        ),
                        SizedBox(height: 8.0.h),
                        Text(
                          artist.fullName,
                          style: CustomTheme.theme.textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                );
              }
            },
          ),
        ),
        SizedBox(height: 16.0.h),
        // ElevatedButton(
        //   onPressed: () => _showArtistDialog(),
        //   child: Text('Add More Artists'),
        // ),
        InkWell(
          onTap: () {
            _showArtistDialog();
          },
          child: Container(
            width: 135.w,
            height: 50.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF).withOpacity(0.04),
              border: Border.all(color: const Color(0xFF373737)),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(
                  Icons.add,
                  color: const Color(0xFFF7F7F7).withOpacity(0.8),
                ),
                Text(
                  'Add more',
                  style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                      color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}

class Artist {
  String profilePhoto;
  String fullName;
  String artistDetails;

  Artist({
    required this.profilePhoto,
    required this.fullName,
    required this.artistDetails,
  });
}
