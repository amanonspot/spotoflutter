// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class EventArtistCardWidget extends StatelessWidget {
  final String artistName;
  final String artistDesc;
  final String artistImg;
  const EventArtistCardWidget({
    super.key,
    required this.artistName,
    required this.artistDesc,
    required this.artistImg,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        SizedBox(
          height: 74.h,
          width: 74.w,
          child: CircleAvatar(
            radius: 74.r,
            backgroundImage: NetworkImage(artistImg),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              Text(artistName,style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w500,color: Colors.black),)
              ,
              SizedBox(
                width: 250.w,
                child: Text(artistDesc,style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.w300,color: Colors.black)),
              ),      
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    
                    child: Image.asset('./assets/auth/icons8-spotify-48.png',
                    height:22.h,width: 22.w,),
                  ),
                  GestureDetector(
                    child: Image.asset('./assets/auth/icons8-apple-music-48.png',height:22.h,width: 22.w),
                  ),
                   GestureDetector(
                    
                    child: Image.asset('./assets/auth/icons8-instagram-48.png',
                    height:22.h,width: 22.w,),
                  ),
                  GestureDetector(
                    child: Image.asset('./assets/auth/icons8-facebook-48.png',height:22.h,width: 22.w),
                  )
                ],
            )
          ],
        )

      ],
    );
  }
}
