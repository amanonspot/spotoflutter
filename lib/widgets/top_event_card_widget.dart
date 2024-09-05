import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/widgets/book_button_widget.dart';


class TopEventCardWidget extends StatelessWidget {
  final String eventName;
  final String eventDate;

  const TopEventCardWidget({
    super.key,
    required this.eventName,
    required this.eventDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 404.h,
      width: 341.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border(
          bottom: BorderSide(
            color: const Color.fromRGBO(166, 122, 235, 1),
            width: 1.5.w,
          ),
        ),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Image.asset(
            'assets/auth/temp_image.png',
              fit: BoxFit.cover,
              height: 340.h,
              width: 341.w,
            ),
          ),
          Positioned( 
            right: 10.w,
            top: 20.h,
            child: Container(
            height:30.h,
            width: 37.w,
            
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(15.r),topRight: Radius.circular(15.r),bottomLeft:Radius.circular(15.r) ,
              bottomRight:Radius.circular(10.r) )
            ),
            child: IconButton(padding: EdgeInsets.zero,onPressed: (){}, icon:  Icon(Icons.favorite_border,color:Colors.white,size: 12.sp,),),
          )), 
          //GlassmorphicIconButton(),
          Positioned(
            top: 350.h,
            child: Container(
              width: 341.w,
              height: 78.h,
              decoration: BoxDecoration(
               color: const Color.fromRGBO(0, 0, 0, 0.1),
               border: Border.all(color: const Color.fromRGBO(0, 0, 1, 0.2),width: 1.5.w)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 10.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          eventName,
                          style: CustomTheme.theme.textTheme.headlineLarge
                        ),
                        Text(
                          eventDate,
                          style:  TextStyle(fontFamily: "Open Sans",fontSize: 10.sp,fontWeight: FontWeight.w400)
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 10.w),
                        child: const BookButtonWidget()),
                      Text("\$999 Onwards",style: TextStyle(fontFamily: "Open Sans",fontSize: 10.sp,fontWeight: FontWeight.w400))
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
