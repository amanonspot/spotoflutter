// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class OrganizerByCardWidget extends StatelessWidget {
  final String clubImage;
  final String clubName;
  final int followers;

  const OrganizerByCardWidget({
    super.key,
    required this.clubImage,
    required this.clubName,
    required this.followers,
  });

  @override
  Widget build(BuildContext context) {
    return  Card(
      elevation: 2.h,
      child: Container(
        height: 240.h,
        width: 159.w,
        
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(bottom: BorderSide(color: const Color.fromRGBO(166, 122, 235, 1),width: 1.5.w)),
          borderRadius: BorderRadius.all(Radius.circular(10.r))
        ),  
        child: Column(
          children: [
            Text("Organised by",style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.w300,color: Colors.black),),
             Text(clubName,style: CustomTheme.theme.textTheme.displayLarge!.copyWith(color: Colors.black),),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 50.h,
                width: 50.w,
                child: CircleAvatar(
                  backgroundImage: NetworkImage(clubImage),
                  radius: 50.r,
                  
                ),
              ),
            ),
           
        
            SizedBox(height: 15.h,),
            Text(followers.toString(),style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.w700,color: Colors.black),),
            SizedBox(height: 10.h,),
            Text("Followers",style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.w400,color: Colors.black)),
            SizedBox(height: 15.h,),
            SizedBox(
              height: 24.h,
              width: 90.w,
              child: ElevatedButton(onPressed: (){},style: const ButtonStyle(
                 
              ), child: Text("Follow",style: CustomTheme.theme.textTheme.labelLarge,),),
            )
          ],
        ),
      ),
    );
  }
}
