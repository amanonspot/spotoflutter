// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class ExperienceCardWidget extends StatelessWidget {
  final String title;
  
 
  const ExperienceCardWidget({
    super.key,
    required this.title,
    
  });

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
     
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal:2.w),
        child: Container(
          
            height: 26.h,
            width: title.length*13.2.w,
           
            //margin: EdgeInsets.symmetric(horizontal:3.h),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(22, 22, 22, 1),
              borderRadius: BorderRadius.circular(10.0.r),
              border: Border(bottom: BorderSide(color: const Color.fromRGBO(166,122,235,1),width: 1.5.w))
            ),
            child: Center(
              child: Text(
                title,
                style: CustomTheme.theme.textTheme.titleMedium
              ),
            ),
          
        ),
      ),
    );
  }
}
