// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class OrganizersCardWidget extends StatelessWidget {
  final String clubImage;
  final String clubName;
  final int followers;

  const OrganizersCardWidget({
    super.key,
    required this.clubImage,
    required this.clubName,
    required this.followers,
  });

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 190.h,
      width: 123.w,
      
      decoration: BoxDecoration(
        color: const Color.fromRGBO(22,22,22, 1),
        borderRadius: BorderRadius.all(Radius.circular(10.r))
      ),  
      child: Column(
        children: [
          SizedBox(height: 10.h,),
           SizedBox(
              height: 48.h,
              width: 48.w,
              child: CircleAvatar(
                backgroundImage: NetworkImage(clubImage),
                radius: 48.r,
                
              ),
            ),
          
          Text(clubName,style: CustomTheme.theme.textTheme.titleLarge,),
      
          SizedBox(height: 10.h,),
          Text(followers.toString(),style: TextStyle(color: Colors.white,fontFamily: "Syne",fontSize: 12.sp,fontWeight: FontWeight.w600)),
          SizedBox(height: 1.h,),
          Text("Followers",style: TextStyle(color: Colors.white,fontFamily: "Open Sans",fontSize: 10.sp,fontWeight: FontWeight.w400)),
          SizedBox(height: 10.h,),
          SizedBox(
              height: 24.h,
              width: 90.w,
              child: ElevatedButton(onPressed: (){},style: const ButtonStyle(
                 
              ), child: Text("Follow",style: CustomTheme.theme.textTheme.labelLarge,),),
            )
        ],
      ),
    );
  }
}
