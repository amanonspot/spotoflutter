// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class EventNameDetailWidget extends StatelessWidget {
  final String eventName;
  const EventNameDetailWidget({
    super.key,
    required this.eventName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      margin: EdgeInsets.all(8.h),
      width: 272.w,
      child: Text(eventName,style: CustomTheme.theme.textTheme.displayLarge!.copyWith(color: Colors.black),),
    );
  }
}
