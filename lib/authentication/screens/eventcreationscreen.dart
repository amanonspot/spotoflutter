import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:spoto/utils/theme.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';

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

  Future<void> pickMedia(MediaType mediaType) async {
    final ImagePicker picker = ImagePicker();
    XFile? pickedFile;

    if (mediaType == MediaType.image) {
      pickedFile = await picker.pickImage(source: ImageSource.gallery);
    } else {
      pickedFile = await picker.pickVideo(source: ImageSource.gallery);
    }

    if (pickedFile != null) {
      setState(() {
        selectedMedia.add(Media(
          type: mediaType,
          file: File(pickedFile!.path),
        ));
      });
    }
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
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ImageVideoPickerScreen(
                                  onMediaSelected: (media) {
                                    setState(() {
                                      selectedMedia.add(media);
                                    });
                                  },
                                ),
                              ),
                            );
                          },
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
                                  color: Color(0xFFF7F7F7).withOpacity(0.80),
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
                                    SizedBox(height: 4),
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
                                SizedBox(width: 40),
                              ],
                            ),
                          ),
                        )
                      : CarouselSlider(
                          options: CarouselOptions(
                            height: 84,
                            viewportFraction: 0.9,
                            enableInfiniteScroll: false,
                            initialPage: 0,
                          ),
                          items: selectedMedia.asMap().entries.map((entry) {
                            int index = entry.key;
                            Media media = entry.value;

                            return Builder(
                              builder: (BuildContext context) {
                                return Stack(
                                  children: [
                                    Container(
                                      width: 345,
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: const Color(0xFF373737),
                                          width: 1,
                                        ),
                                      ),
                                      child: media.type == MediaType.image
                                          ? Image.file(media.file,
                                              fit: BoxFit.cover)
                                          : VideoPlayerWidget(media
                                              .file), // Implement VideoPlayerWidget
                                    ),
                                    Positioned(
                                      top: 5,
                                      right: 5,
                                      child: IconButton(
                                        icon: Icon(Icons.close,
                                            color: Colors.red),
                                        onPressed: () {
                                          removeMedia(index);
                                        },
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          }).toList()
                            ..add(
                              Builder(
                                builder: (BuildContext context) {
                                  return GestureDetector(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: Text('Add Media'),
                                            content: Text(
                                                'Pick an image or video to add.'),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  pickMedia(MediaType.image);
                                                  Navigator.of(context).pop();
                                                },
                                                child: Text('Pick Image'),
                                              ),
                                              TextButton(
                                                onPressed: () {
                                                  pickMedia(MediaType.video);
                                                  Navigator.of(context).pop();
                                                },
                                                child: Text('Pick Video'),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.black.withOpacity(0.5),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Icon(Icons.add,
                                          color: Colors.white, size: 60),
                                    ),
                                  );
                                },
                              ),
                            ),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: TextFormField(
                          readOnly: true,
                          controller: TextEditingController(text: fromDateTime),
                          decoration: InputDecoration(
                            labelText: 'From',
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          onTap: () => _selectDateTime('from'),
                        ),
                      ),
                      SizedBox(width: 16.0),
                      Expanded(
                        child: TextFormField(
                          readOnly: true,
                          controller: TextEditingController(text: toDateTime),
                          decoration: InputDecoration(
                            labelText: 'To',
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          onTap: () => _selectDateTime('to'),
                        ),
                      ),
                    ],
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
