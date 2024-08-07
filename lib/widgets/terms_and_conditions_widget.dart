import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class TermsAndConditionsWidget extends StatelessWidget {
  const TermsAndConditionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170.h,
      width: 341.w,
      decoration: BoxDecoration(
        color:  const Color.fromRGBO(20, 20, 20, 1),
        borderRadius: BorderRadius.all(Radius.circular(10.r))
      ),
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
             const  Icon(Icons.play_arrow,color: Color.fromRGBO(166, 122, 235, 1),size: 10,),
             Container(
              width: 287.w,
              height: 44.h,
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              child: const Text("Join us for an electrifying night of beats and more rhythms at our college DJ evening.",style: 
              TextStyle(color: Color.fromRGBO(166, 166, 166, 1)),),
             )
            ],
          ),
           Row(
      
            children: [
             const  Icon(Icons.play_arrow,color: Color.fromRGBO(166, 122, 235, 1),size: 10,),
             Container(
              width: 287.w,
              height: 44.h,
              margin: EdgeInsets.only(left: 10.w),
              child: const Text("Join us for an electrifying night of beats and more rhythms at our college DJ evening.",style: 
              TextStyle(color: Color.fromRGBO(166, 166, 166, 1)),),
             )
            ],
          ),
           Row(
          
            children: [
             const  Icon(Icons.play_arrow,color: Color.fromRGBO(166, 122, 235, 1),size: 10,),
             Container(
              width: 287.w,
              height: 44.h,
              margin: EdgeInsets.only(left: 10.w),
              child: const Text("Join us for an electrifying night of beats and more rhythms at our college DJ evening.",style: 
              TextStyle(color: Color.fromRGBO(166, 166, 166, 1)),),
             )
            ],
          ),
          Center(
            child: Text("Read all T&C",style: TextStyle(
                        color: const Color.fromRGBO(250, 35, 59, 1),
                        fontSize: 12.0.sp,
                        fontWeight: FontWeight.w300,
                      ),),
          )
        ],
      ),
    );
  }
}