import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/widgets/book_button_widget.dart';

class EventCardWidget extends StatelessWidget {
  final String eventName;
  final String eventDate;

  const EventCardWidget({
    super.key,
    required this.eventName,
    required this.eventDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350.h,
      width: 266.w,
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
            child: Image.network(
            'https://s3-alpha-sig.figma.com/img/a444/96fa/78dda621631d0292fdb30bbd6fec3190?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=ajIyomdyGqoDwmw513B2BP~BJaOdHBjQI-YI8elnfNwL1AVlLoxMUwazQd4aLxQKMxjo7q9jlM8kP~9~5ovr-JXw3pfMSwIgfovl9njzYID9QnthY0KSZ4jj0azmwYmZe6lmeHt1KplacR7lxVAaAlt3onHC~9zEnuS5t9ztxxOVwlZtg9-n422s5--KoCw1RQgkjw8IoW5~v-t7NAokcP8CfhpQ3eI2eR-GuDxj1yxV7osF6aQL6ZekZ-4ul3y4~ny4tx403m-NaQE0HTnEB2QNwa9lNvCjxTwOBusF~BJYS5Mfbsh~f3E-BvSjX5Pko6ZuJINtNNXXZFf9G2OJPA__',
              fit: BoxFit.cover,
              height: 283.h,
              width: 266.w,
            ),
          ),
        
          //GlassmorphicIconButton(),
          Positioned(
            top: 300.h,
            child: Container(
              width: 266.w,
              height: 78.h,
              decoration: BoxDecoration(
               color: const Color.fromRGBO(0, 0, 0, 0.1),
               border: Border.all(color: const Color.fromRGBO(0, 0, 1, 0.2),width: 1.5.w)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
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
                 
                      Container(
                        margin: EdgeInsets.only(right: 28.w,bottom:30.h),
                        child: const BookButtonWidget()),
                     
                    
                  
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
