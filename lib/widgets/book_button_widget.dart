import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/Event%20Detail/screens/event_detail_screen.dart';
import 'package:spoto/utils/theme.dart';


class BookButtonWidget extends StatelessWidget {
  const BookButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 33.53.h,
      width: 110.w,
       
      child: ElevatedButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return const EventDetailPage();
        }));
      }, child: SizedBox(
        height:12.04.h ,
        width:74.35.w ,
      
        child: Text("Book Now",style: CustomTheme.theme.textTheme.labelLarge,))),
    );
  }
}