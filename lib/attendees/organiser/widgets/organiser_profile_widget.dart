// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class OrganiserProfileWidget extends StatelessWidget {
  final int events;
  final int nums;
  final double rating;

  const OrganiserProfileWidget({
    super.key,
    required this.events,
    required this.nums,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 100.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text('$events+',style: CustomTheme.theme.textTheme.titleLarge,),
              Text('Events',style: TextStyle(fontSize: 10.sp,fontWeight: FontWeight.w400,
              color: const Color.fromRGBO(169, 169,169, 1 )),)
            ],
          ),
          
           Column(
            children: [
              Text(nums.toString(),style: CustomTheme.theme.textTheme.titleLarge,),
              Text('Followers',style: TextStyle(fontSize: 10.sp,fontWeight: FontWeight.w400,
              color: const Color.fromRGBO(169, 169,169, 1 )),)
            ],
          ),
           Column(
            children: [
              Text(rating.toString(),style: CustomTheme.theme.textTheme.titleLarge,),
              Text('Ratings',style: TextStyle(fontSize: 10.sp,fontWeight: FontWeight.w400,
              color: const Color.fromRGBO(169, 169,169, 1 )),)
            ],
          ),
        ],
      ),
    );
  }
}
