import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:spoto/utils/theme.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';
import 'package:image_cropper/image_cropper.dart';

import 'artistwidget.dart';
import 'imagevideopickerscreen.dart';
import 'videoplayerwidget.dart';

class EventCreationScreen extends StatefulWidget {
  const EventCreationScreen({super.key});

  @override
  State<EventCreationScreen> createState() => _EventCreationScreenState();
}

class _EventCreationScreenState extends State<EventCreationScreen> {
  String? selectedeventtype;
  String? selectedeventcategory;
  List<String> eventtypes = ['Stand Up Comedy', 'Concert'];
  List<String> eventcategory = ['Convention', 'Seminars', 'Product Launches'];
  List<Media> selectedMedia = [];
  List<String> eventTags = [
    "Comedy",
    "DJ",
    "Experience",
    "Open Mic",
    "Music",
    "Exhibition & Trade Fair",
    "Sketching",
    "Hip-Hop",
    "Workshops",
    "Techno",
    "Art",
    "Dance",
    "Concert",
    "Experience",
    "Open Mic",
    "Music",
    "Exhibition & Trade Fair",
    "Sketching",
    "Hip-Hop",
    "Workshops",
    "Techno",
    "Art",
    "Dance",
    "Concert",
    "Experience",
    "Open Mic",
    "Music",
    "Exhibition & Trade Fair",
    "Sketching",
  ];
  List<String> selectedEventTags = [];

  void handleTagSelection(String tag) {
    setState(() {
      if (selectedEventTags.contains(tag)) {
        selectedEventTags.remove(tag);
      } else {
        selectedEventTags.add(tag);
      }
    });
  }

  Future<void> pickMedia() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.media,
      allowMultiple: true,
    );

    if (result != null) {
      List<Media> mediaList = [];

      for (var file in result.files) {
        MediaType mediaType = file.extension == 'mp4' || file.extension == 'mov'
            ? MediaType.video
            : MediaType.image;
        Media media = Media(
          type: mediaType,
          file: File(file.path!),
        );

        if (mediaType == MediaType.image) {
          // Crop the image
          File? croppedFile = await _cropImage(media.file);
          if (croppedFile != null) {
            mediaList.add(Media(type: MediaType.image, file: croppedFile));
          }
        } else if (mediaType == MediaType.video) {
          // Resize the video
          File? resizedFile = await _resizeVideo(media.file);
          if (resizedFile != null) {
            mediaList.add(Media(type: MediaType.video, file: resizedFile));
          }
        }
      }

      // Append the new media to the existing list without replacing it
      setState(() {
        selectedMedia.addAll(mediaList);
      });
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
    // Implement your video resizing logic here using ffmpeg or a similar package.
    // For now, we'll just return the original file as a placeholder.
    return videoFile;
  }

  void removeMedia(int index) {
    setState(() {
      selectedMedia.removeAt(index);
    });
  }

  String fromDateTime = '';
  String toDateTime = '';

  final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
  final DateFormat timeFormat = DateFormat('HH:mm');

  Future<void> _selectDateTime(String field) async {
    final DateTime now = DateTime.now();

    // Show Date Picker
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (selectedDate != null) {
      // Show Time Picker
      TimeOfDay? selectedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(now),
      );

      if (selectedTime != null) {
        final DateTime dateTime = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          selectedTime.hour,
          selectedTime.minute,
        );

        final String formattedDateTime =
            '${dateFormat.format(selectedDate)} ${timeFormat.format(dateTime)}';

        setState(() {
          if (field == 'from') {
            fromDateTime = formattedDateTime;
          } else {
            toDateTime = formattedDateTime;
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double progress1 = 0.5;
    double progress2 = 0;
    double progress3 = 0;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: SizedBox(
            height: 30.h,
            width: 36.w,
            child: IconButton(
                onPressed: () {}, icon: const Icon(Icons.arrow_left))),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 2.h,
                  width: 125.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(0.r),
                          topRight: Radius.circular(10.r),
                          bottomLeft: Radius.circular(10.r),
                          bottomRight: Radius.circular(0.r))),
                  child: LinearProgressIndicator(
                    value: progress1,
                    backgroundColor: const Color.fromRGBO(217, 217, 217, 0.6),
                    color: const Color.fromRGBO(177, 240, 655, 1),
                  ),
                ),
                Container(
                  height: 2.h,
                  width: 125.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(0.r),
                          topRight: Radius.circular(10.r),
                          bottomLeft: Radius.circular(10.r),
                          bottomRight: Radius.circular(0.r))),
                  child: LinearProgressIndicator(
                    value: progress2,
                    backgroundColor: const Color.fromRGBO(217, 217, 217, 0.6),
                    color: const Color.fromRGBO(177, 240, 655, 1),
                  ),
                ),
                Container(
                  height: 2.h,
                  width: 125.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(0.r),
                          topRight: Radius.circular(10.r),
                          bottomLeft: Radius.circular(10.r),
                          bottomRight: Radius.circular(0.r))),
                  child: LinearProgressIndicator(
                    value: progress3,
                    backgroundColor: const Color.fromRGBO(217, 217, 217, 0.6),
                    color: const Color.fromRGBO(177, 240, 655, 1),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(left: 24.w, top: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Step 1",
                    style: CustomTheme.theme.textTheme.headlineMedium,
                  ),
                  Text(
                    "Tell us about your event",
                    style: CustomTheme.theme.textTheme.displayLarge!
                        .copyWith(fontSize: 20.sp),
                  ),
                  SizedBox(
                    height: 36.h,
                    width: 266.w,
                    child: Text(
                      "Maximize your outreach with our intuitive email marketing tool. Design stunning emails.",
                      style: CustomTheme.theme.textTheme.bodySmall,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  const TextInputFormWidget(
                      title: 'Company Name/Host', hintText: 'Company Name'),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    'Choose Event Type',
                    style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  DropdownButtonFormField<String>(
                    value: selectedeventtype,
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedeventtype = newValue;
                      });
                    },
                    items: eventtypes.map((String event) {
                      return DropdownMenuItem<String>(
                        value: event,
                        child: Container(
                          color: Colors
                              .black, // Set background color of each item to black
                          padding: EdgeInsets.symmetric(
                              vertical: 3.0.h,
                              horizontal: 10.0.w), // Adjust padding
                          child: Text(
                            event,
                            style: CustomTheme.theme.textTheme.labelSmall
                                ?.copyWith(
                              color: Colors
                                  .white, // Text color set to white for contrast
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(12.r))),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.0.w, vertical: 5.h),
                    ),
                    dropdownColor: Colors
                        .black, // Set background color of the dropdown to black
                    iconEnabledColor: Colors
                        .white, // Change the dropdown arrow color to white
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Text(
                    'Choose Event Category',
                    style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  DropdownButtonFormField<String>(
                    value: selectedeventcategory,
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedeventcategory = newValue;
                      });
                    },
                    items: eventcategory.map((String event) {
                      return DropdownMenuItem<String>(
                        value: event,
                        child: Container(
                          color: Colors
                              .black, // Set background color of each item to black
                          padding: EdgeInsets.symmetric(
                              vertical: 3.0.h,
                              horizontal: 10.0.w), // Adjust padding
                          child: Text(
                            event,
                            style: CustomTheme.theme.textTheme.labelSmall
                                ?.copyWith(
                              color: Colors
                                  .white, // Text color set to white for contrast
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(12.r))),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.0.w, vertical: 5.h),
                    ),
                    dropdownColor: Colors
                        .black, // Set background color of the dropdown to black
                    iconEnabledColor: Colors
                        .white, // Change the dropdown arrow color to white
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Text(
                    'Define your event',
                    style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  TagCarousel(
                    tags: eventTags,
                    selectedTags: selectedEventTags,
                    onTagSelected: handleTagSelection,
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  const TextInputFormWidget(
                      title: 'Add custom keyword', hintText: ''),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    'Add photo, videos and more',
                    style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  selectedMedia.isEmpty
                      ? GestureDetector(
                          onTap: pickMedia,
                          child: Container(
                            height: 84.h,
                            width: 345.w,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12.r)),
                              color: const Color(0xFFFFFFFF).withOpacity(0.04),
                              border: Border.all(
                                color: const Color(0xFF373737),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Icon(
                                  Icons.add,
                                  size: 60,
                                  color:
                                      const Color(0xFFF7F7F7).withOpacity(0.80),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Add Flyer, Photos, Videos etc',
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              color: const Color(0xFFF7F7F7)
                                                  .withOpacity(0.80)),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      'Best fit 1080 X 1350 (4:5) Portrait/vertical',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                              color: const Color(0xFFC1C1C1)),
                                    )
                                  ],
                                ),
                                SizedBox(width: 40.w),
                              ],
                            ),
                          ),
                        )
                      : Column(
                          children: [
                            CarouselSlider(
                              options: CarouselOptions(
                                height: 250.h,
                                viewportFraction: 0.9,
                                enableInfiniteScroll: false,
                                initialPage: 0,
                              ),
                              items: selectedMedia.map((media) {
                                return Builder(
                                  builder: (BuildContext context) {
                                    return Stack(
                                      children: [
                                        Container(
                                          width: 200.w,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 5.0.w),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                            border: Border.all(
                                              color: const Color(0xFF373737),
                                              width: 1,
                                            ),
                                          ),
                                          child: media.type == MediaType.image
                                              ? ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.r),
                                                  child: Image.file(
                                                    media.file,
                                                    fit: BoxFit.cover,
                                                  ),
                                                )
                                              : VideoPlayerWidget(media.file),
                                        ),
                                        Positioned(
                                          top: 5,
                                          right: 5,
                                          child: IconButton(
                                            icon: const Icon(Icons.close,
                                                color: Colors.red),
                                            onPressed: () {
                                              setState(() {
                                                selectedMedia.remove(media);
                                              });
                                            },
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              }).toList(),
                            ),
                            SizedBox(height: 20.h),
                            GestureDetector(
                              onTap: pickMedia,
                              child: Container(
                                height: 50.h,
                                width: 145.w,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(12.r)),
                                  color:
                                      const Color(0xFFFFFFFF).withOpacity(0.04),
                                  border: Border.all(
                                    color: const Color(0xFF373737),
                                    width: 1,
                                  ),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.add,
                                        color: const Color(0xFFF7F7F7)
                                            .withOpacity(0.80),
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        'Add More',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                color: const Color(0xFFF7F7F7)
                                                    .withOpacity(0.80)),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                  SizedBox(
                    height: 30.h,
                  ),
                  const TextInputFormWidget(title: 'Event Title', hintText: ''),
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Details of your event',
                          style: CustomTheme.theme.textTheme.headlineMedium
                              ?.copyWith(
                                  color:
                                      const Color(0xFFF7F7F7).withOpacity(0.8)),
                        ),
                        SizedBox(
                          height: 15.h,
                        ),
                        Container(
                          height: 128.h,
                          width: 345.w,
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.all(Radius.circular(12.r)),
                            color: const Color(0xFFFFFFFF).withOpacity(0.04),
                            border: Border.all(
                              color: const Color(0xFF373737),
                              width: 1,
                            ),
                          ),
                          child: TextFormField(
                            style: const TextStyle(color: Colors.white),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Text(
                    'Set the date of your event',
                    style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _selectDateTime('from'),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 5.0.w, vertical: 26.0.h),
                              decoration: BoxDecoration(
                                color:
                                    const Color(0xFFFFFFFF).withOpacity(0.04),
                                border:
                                    Border.all(color: const Color(0xFF373737)),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Row(
                                children: [
                                  if (fromDateTime.isNotEmpty) ...[
                                    Icon(Icons.calendar_today,
                                        size: 16.0, color: Colors.grey),
                                    SizedBox(width: 8.0),
                                    Text(
                                      dateFormat
                                          .format(DateTime.parse(fromDateTime)),
                                      style: CustomTheme
                                          .theme.textTheme.labelMedium
                                          ?.copyWith(
                                              color: const Color(0xFFF7F7F7)
                                                  .withOpacity(0.8)),
                                    ),
                                    SizedBox(
                                        width:
                                            16.0), // Spacing between date and time
                                    Icon(Icons.access_time,
                                        size: 16.0, color: Colors.grey),
                                    SizedBox(width: 8.0),
                                    Text(
                                      timeFormat
                                          .format(DateTime.parse(fromDateTime)),
                                      style: CustomTheme
                                          .theme.textTheme.labelMedium
                                          ?.copyWith(
                                              color: const Color(0xFFF7F7F7)
                                                  .withOpacity(0.8)),
                                    ),
                                  ] else
                                    Row(
                                      children: [
                                        const Icon(Icons.calendar_today,
                                            size: 20.0, color: Colors.grey),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        Text(
                                          'Select From Date & Time',
                                          style: CustomTheme
                                              .theme.textTheme.labelMedium
                                              ?.copyWith(
                                                  color: const Color(0xFFF7F7F7)
                                                      .withOpacity(0.8)),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 16.0.w),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _selectDateTime('to'),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12.0.w, vertical: 26.0.h),
                              decoration: BoxDecoration(
                                color:
                                    const Color(0xFFFFFFFF).withOpacity(0.04),
                                border:
                                    Border.all(color: const Color(0xFF373737)),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Row(
                                children: [
                                  if (toDateTime.isNotEmpty) ...[
                                    const Icon(Icons.calendar_today,
                                        size: 16.0, color: Colors.grey),
                                    SizedBox(width: 8.0.w),
                                    Text(
                                      dateFormat
                                          .format(DateTime.parse(toDateTime)),
                                      style: CustomTheme
                                          .theme.textTheme.labelMedium
                                          ?.copyWith(
                                              color: const Color(0xFFF7F7F7)
                                                  .withOpacity(0.8)),
                                    ),
                                    SizedBox(
                                        width: 16.0
                                            .w), // Spacing between date and time
                                    const Icon(Icons.access_time,
                                        size: 16.0, color: Colors.grey),
                                    SizedBox(width: 8.0),
                                    Text(
                                      timeFormat
                                          .format(DateTime.parse(toDateTime)),
                                      style: CustomTheme
                                          .theme.textTheme.labelMedium
                                          ?.copyWith(
                                              color: const Color(0xFFF7F7F7)
                                                  .withOpacity(0.8)),
                                    ),
                                  ] else
                                    Row(
                                      children: [
                                        const Icon(Icons.calendar_today,
                                            size: 20.0, color: Colors.grey),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        Text(
                                          'Select To Date & Time',
                                          style: CustomTheme
                                              .theme.textTheme.labelMedium
                                              ?.copyWith(
                                                  color: const Color(0xFFF7F7F7)
                                                      .withOpacity(0.8)),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Text(
                    'Location(city)*',
                    style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Container(
                    height: 84.h,
                    width: 345.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(12.r)),
                      color: const Color(0xFFFFFFFF).withOpacity(0.04),
                      border: Border.all(
                        color: const Color(0xFF373737),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SvgPicture.asset('assets/auth/locationicon.svg'),
                        Text(
                          'Bangalore, KA',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  color: const Color(0xFFF7F7F7)
                                      .withOpacity(0.80)),
                        ),
                        SizedBox(width: 40.w),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Text(
                    'Venue',
                    style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Container(
                    height: 84.h,
                    width: 345.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(12.r)),
                      color: const Color(0xFFFFFFFF).withOpacity(0.04),
                      border: Border.all(
                        color: const Color(0xFF373737),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SvgPicture.asset('assets/auth/locationicon.svg'),
                        Text(
                          'Bangalore, KA',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  color: const Color(0xFFF7F7F7)
                                      .withOpacity(0.80)),
                        ),
                        SizedBox(width: 40.w),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Text(
                    "Step 2",
                    style: CustomTheme.theme.textTheme.headlineMedium,
                  ),
                  Text(
                    "Make it stand out",
                    style: CustomTheme.theme.textTheme.displayLarge!
                        .copyWith(fontSize: 20.sp),
                  ),
                  SizedBox(
                    height: 36.h,
                    width: 266.w,
                    child: Text(
                      "Maximize your outreach with our intuitive email marketing tool. Design stunning emails.",
                      style: CustomTheme.theme.textTheme.bodySmall,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  ArtistCarousel(),
                  SizedBox(
                    height: 30.h,
                  ),
                  Text(
                    "Step 3",
                    style: CustomTheme.theme.textTheme.headlineMedium,
                  ),
                  Text(
                    "Finish and publish",
                    style: CustomTheme.theme.textTheme.displayLarge!
                        .copyWith(fontSize: 20.sp),
                  ),
                  SizedBox(
                    height: 36.h,
                    width: 266.w,
                    child: Text(
                      "Maximize your outreach with our intuitive email marketing tool. Design stunning emails.",
                      style: CustomTheme.theme.textTheme.bodySmall,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  const TextInputFormWidget(
                      title: 'Ticket name',
                      hintText: 'Enter short, distinct name...'),
                  SizedBox(
                    height: 10.h,
                  ),
                  const TextInputFormWidget(
                      title: 'Description', hintText: 'Optional details...'),
                  SizedBox(
                    height: 10.h,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  const TextInputFormWidget(
                      title: 'Sale starts', hintText: 'Immediately '),
                  SizedBox(
                    height: 10.h,
                  ),
                  const TextInputFormWidget(
                      title: 'Sale ends', hintText: 'Immediately '),
                  SizedBox(
                    height: 10.h,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TextInputFormWidget extends StatelessWidget {
  final String title;
  final String hintText;
  const TextInputFormWidget({
    super.key,
    required this.title,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: CustomTheme.theme.textTheme.headlineMedium
                ?.copyWith(color: const Color(0xFFF7F7F7).withOpacity(0.8)),
          ),
          SizedBox(
            height: 15.h,
          ),
          SizedBox(
            width: 345.w,
            child: TextFormField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFFFFFFF).withOpacity(0.04),
                  // border: OutlineInputBorder(
                  //   borderRadius: BorderRadius.circular(12.0), // Rounded edges
                  //   borderSide: BorderSide(
                  //     color: Color(0xFF373737), // Border color
                  //     width: 2.0, // Border width
                  //   ),
                  // ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0), // Rounded edges
                    borderSide: BorderSide(
                      color: const Color(0xFF373737), // Border color
                      width: 2.0.w, // Border width
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0), // Rounded edges
                    borderSide: BorderSide(
                      color: const Color(0xFF373737), // Border color
                      width: 2.0.w, // Border width
                    ),
                  ),
                  hintText: hintText,
                  hintStyle: CustomTheme.theme.textTheme.titleSmall?.copyWith(
                      color: const Color(0xFFF7F7F7).withOpacity(0.8)),
                  contentPadding: EdgeInsets.all(18.h)),
            ),
          ),
          SizedBox(
            height: 20.h,
          )
        ],
      ),
    );
  }
}

class TagCarousel extends StatelessWidget {
  final List<String> tags;
  final List<String> selectedTags;
  final Function(String tag) onTagSelected;

  const TagCarousel({
    super.key,
    required this.tags,
    required this.selectedTags,
    required this.onTagSelected,
  });

  @override
  Widget build(BuildContext context) {
    // Splitting the tags into chunks of 8 for rows
    final List<List<String>> rows = [];
    for (int i = 0; i < tags.length; i += 8) {
      rows.add(tags.sublist(i, i + 8 > tags.length ? tags.length : i + 8));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: rows.map((rowTags) => buildTagRow(rowTags)).toList(),
      ),
    );
  }

  Widget buildTagRow(List<String> rowTags) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: rowTags.map((tag) {
        bool isSelected = selectedTags.contains(tag);
        return GestureDetector(
          onTap: () {
            onTagSelected(tag);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 8.0.h),
            margin: EdgeInsets.symmetric(horizontal: 4.0.w, vertical: 8.0.h),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFfA67AEB)
                  : const Color(0xFFFFFFFF).withOpacity(0.04),
              borderRadius: BorderRadius.circular(20.0),
              border: isSelected
                  ? Border.all()
                  : Border.all(color: Color(0xFF373737)),
            ),
            child: Text(
              tag,
              style: CustomTheme.theme.textTheme.labelMedium?.copyWith(
                // color: isSelected ? Colors.black : Colors.white,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
