import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GalleryWidget extends StatelessWidget {
  final String img;

  const GalleryWidget({super.key, required this.img});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170.h,
      width: 230.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10.r)),
        // Optionally add a border or shadow for better visuals
        // border: Border.all(color: Colors.grey, width: 2),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.3),
        //     spreadRadius: 2,
        //     blurRadius: 5,
        //     offset: Offset(0, 3),
        //   ),
        // ],
      ),
      clipBehavior: Clip.antiAlias, // Ensures that the image is clipped properly
      child: Image.network(
        img,
        fit: BoxFit.cover, // Ensures the image covers the entire container
      ),
    );
  }
}
