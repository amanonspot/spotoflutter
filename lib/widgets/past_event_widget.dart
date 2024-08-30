import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/widgets/rate_button_widget.dart';

class PastEventCardWidget extends StatelessWidget {
  final String eventName;
  final String eventDate;

  const PastEventCardWidget({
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
            child: Image.network(
              'https://s3-alpha-sig.figma.com/img/a444/96fa/78dda621631d0292fdb30bbd6fec3190?Expires=1725235200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=cNYFEmjtwwXbrYnsbD6SCAdTIbguESF6CxPqm~~rNs623rHdfjxOdiG4VwBk~aASxd7rQmSckLI-i-EB6w50o3gSCgXE225cJEY0EWKK6kciPdWHfcfOpHxmBB9rzrATZKY3r9e-PkSjEiHiYgRc6yNjtjHKImfqv4kNpFGpkN~wVeJGu2rrT8Ff4nws15LiTb8MAwBfj6Y4cAOxTGd5VhcUvZOy99n0Mj49T6QuhJnpX9LygCYngwAz0UenkrXyQ-G0x~ZQpB2vgNYxCjWylFZcYlx58TRHKbxGCff7xfpnnFhHXV~mzOi5jEsYQ9Ynke~mPrjpQBb79O~ykk6ANg__',
              fit: BoxFit.cover,
              height: 340.h,
              width: 341.w,
            ),
          ),
          Positioned(
            right: 10.w,
            top: 20.h,
            child: Container(
              height: 30.h,
              width: 37.w,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () {},
                icon:  Icon(Icons.favorite_border, color: Colors.white, size: 14.sp,),
              ),
            ),
          ),
          Positioned(
            left: 10.w,
            top: 20.h,
            child: Container(
              height: 30.h,
              width: 37.w,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () {},
                icon:  Icon(Icons.upload, color: Colors.white, size: 14.sp,),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: 341.w,
              height: 78.h,
              decoration: BoxDecoration(
                color: const Color.fromRGBO(0, 0, 0, 0.1),
                border: Border.all(color: const Color.fromRGBO(0, 0, 1, 0.2), width: 1.5.w),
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
                        SizedBox(height: 20.h,),
                        Text(
                          eventName,
                          style: CustomTheme.theme.textTheme.headlineLarge,
                        ),
                        Text(
                          eventDate,
                          style: TextStyle(fontFamily: "Open Sans", fontSize: 10.sp, fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                  
                  Container(
                    margin: EdgeInsets.only(bottom: 15.h,right: 10.w),
                    child:  Column(
                      children: [
                        SizedBox(height: 25.h,),
                        const RateButtonWidget(),
                      ],
                    ),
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
