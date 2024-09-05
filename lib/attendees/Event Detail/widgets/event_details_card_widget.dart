// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class EventDetailsCardWidget extends StatelessWidget {
  final  String  eventName;
  final  String date;
  final  String  time;
  final  String address;
  const EventDetailsCardWidget({
    super.key,
    required this.eventName,
    required this.date,
    required this.time,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height:231.h ,
      width: 291.w,
      decoration: const BoxDecoration(
        color: Color.fromRGBO(166, 122, 235, 1)
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
                Text(eventName,style: CustomTheme.theme.textTheme.displayLarge!.copyWith(fontSize: 20.sp),),
                Container(
                  height: 26.h,
                  width: 26.22.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(26.r)),
                    color: const Color.fromRGBO(217, 217, 217, 1)
                  ),
                  child: Icon(Icons.upload_file,color: Colors.white,size: 12.h.w,),
                )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                 children: [
                  Text("Date",style: CustomTheme.theme.textTheme.labelSmall,),
                  Text(date,style: CustomTheme.theme.textTheme.titleMedium)
                 ],
              ),
              Column(
                children: [
                  Text("TIME",style: CustomTheme.theme.textTheme.labelSmall),
                  Text(time,style: CustomTheme.theme.textTheme.titleMedium)
                ],
              )
            ],
          ),
          Text("Location",style: CustomTheme.theme.textTheme.labelSmall),
          SizedBox(
            height: 36.h,
            width: 185.w,
            child: Text(address
            ,style: CustomTheme.theme.textTheme.titleMedium),
          )
        ],
      ),
    );
  }
}
