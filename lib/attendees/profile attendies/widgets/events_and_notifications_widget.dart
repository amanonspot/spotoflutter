import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class EventsAndNotificationsWidget extends StatelessWidget {
  const EventsAndNotificationsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250.h,
      width: 361.w,
      decoration: BoxDecoration(
         borderRadius: BorderRadius.all(Radius.circular(10.r)),
         color: const Color.fromRGBO(22, 22, 22, 1)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('New events',style: CustomTheme.theme.textTheme.titleMedium,),
                SizedBox(
                  height: 36.h,
                  width: 312.w,
                  child:  Text('Tell me when new events are announced by performers and more I’m following',
                  style: CustomTheme.theme.textTheme.labelSmall!.copyWith(
                    color: const Color.fromRGBO(147, 147, 147, 1)
                  ,fontWeight: FontWeight.w400),),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('New events',style: CustomTheme.theme.textTheme.titleMedium,),
                SizedBox(
                  height: 36.h,
                  width: 312.w,
                  child:  Text('Tell me when new events are announced by performers and more I’m following',
                  style: CustomTheme.theme.textTheme.labelSmall!.copyWith(
                    color: const Color.fromRGBO(147, 147, 147, 1)
                  ,fontWeight: FontWeight.w400),),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('New events',style: CustomTheme.theme.textTheme.titleMedium,),
                SizedBox(
                  height: 36.h,
                  width: 312.w,
                  child:  Text('Tell me when new events are announced by performers and more I’m following',
                  style: CustomTheme.theme.textTheme.labelSmall!.copyWith(
                    color: const Color.fromRGBO(147, 147, 147, 1)
                  ,fontWeight: FontWeight.w400),),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}