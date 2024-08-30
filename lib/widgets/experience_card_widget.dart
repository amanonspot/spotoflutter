// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class ExperienceCardWidget extends StatefulWidget {
  final String title;
  
 
  const ExperienceCardWidget({
    super.key,
    required this.title,
    
  });

  @override
  State<ExperienceCardWidget> createState() => _ExperienceCardWidgetState();
}

class _ExperienceCardWidgetState extends State<ExperienceCardWidget> {
  @override
   bool isPress = false;
  @override
  Widget build(BuildContext context) {
   
    return  GestureDetector(
      onTap: (){
        setState(() {
          isPress=!isPress;
        });
      },
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal:2.w),
        child: Container(
          
            height: 26.h,
            width: widget.title.length*13.2.w,
           
            //margin: EdgeInsets.symmetric(horizontal:3.h),
            decoration: BoxDecoration(
              color: isPress ==true? const Color.fromRGBO(166, 122, 235, 1): const Color.fromRGBO(22, 22, 22, 1),
              borderRadius: BorderRadius.circular(10.0.r),
            ),
            child: Center(
              child: Text(
                widget.title,
                style: CustomTheme.theme.textTheme.titleMedium!.copyWith(color: isPress ==true? const Color.fromRGBO(255, 255, 255, 1):const Color.fromRGBO(255, 255, 255, .8) )
              ),
            ),
          
        ),
      ),
    );
  }
}
