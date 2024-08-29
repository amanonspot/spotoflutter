// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class ShowFlowArtistWidget extends StatelessWidget {
  final  String  img;
  final  String  name;
  final  String  from;
  final String to;
  final String desc;
  const ShowFlowArtistWidget({
    super.key,
    required this.img,
    required this.name,
    required this.from,
    required this.to,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return  Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            SizedBox(
              height: 44.h,
              width: 44.w,
              child: CircleAvatar(
                radius: 44.r,
                backgroundImage: NetworkImage(img),
              ),
            ),
            Text(name,style:CustomTheme.theme.textTheme.labelMedium!.copyWith(color: Colors.black))
          ],
  
        ),
        const Icon(Icons.play_arrow , color: Colors.purple,),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$from - $to" ,style: CustomTheme.theme.textTheme.labelMedium!.copyWith(color: Colors.black),),
            SizedBox(width: 250.w,child: Text(desc,style: TextStyle(
              fontSize: 12.sp,fontWeight: FontWeight.w300,color: Colors.black 
            ),))
          ],
        )
      ],
    ); 
  }
}
