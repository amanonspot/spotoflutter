// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class LocationEventWidget extends StatelessWidget {
  final String placeName;
  final String address;
  const LocationEventWidget({
    super.key,
    required this.placeName,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40.h,
          width: 30.w,
          decoration: const BoxDecoration(
            color: Color.fromRGBO(241, 241, 241, 1),
          ),
          child: const Icon(Icons.location_on),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                placeName,
                style: CustomTheme.theme.textTheme.titleMedium!.copyWith(color: Colors.black),
              ),
              SizedBox(height: 5.h),
              Text(
                address,
                style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.w300,color: Colors.black)),
              
            ],
          ),
        ),
      ],
    );
  }
}
