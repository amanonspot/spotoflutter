// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class BookingCardWidget extends StatelessWidget {
  final String  eventTime;
  final String  eventDate;
  const BookingCardWidget({
    super.key,
    required this.eventTime,
    required this.eventDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64.h,
      width: 341.w,
      margin: EdgeInsets.only(top: 20.h,left: 26.w,right: 26.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topLeft:Radius.circular(10.r),topRight: Radius.circular(10.r),
        bottomLeft:Radius.circular(0.r) ,bottomRight:Radius.circular(10.r) ),
        color: const Color.fromRGBO(166, 122, 235, 1)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(margin: EdgeInsets.only(left: 42.w),child: Icon(Icons.cloud_upload_rounded,color: Colors.white,size: 38.h,)),
          Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("$eventDate l $eventTime IST",style: CustomTheme.theme.textTheme.labelLarge,),
                Text("Your booking is  confirmed",style: CustomTheme.theme.textTheme.titleLarge,)
              ],
            ),
          
          Container(
            margin: EdgeInsets.only(right: 27.w),child: const Icon(Icons.upload_file))
        ],
      ),
    );
  }
}
