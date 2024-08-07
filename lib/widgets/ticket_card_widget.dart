import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class TicketCardWidget extends StatelessWidget {
  final double progress;

  const TicketCardWidget({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final double progressBarWidth = MediaQuery.of(context).size.width * 0.9;
    final double filledWidth = progressBarWidth * (progress / 100);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none, // Ensure text is visible even if it overflows
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                height: 4.0.h, // Increased height for better visibility
                width: progressBarWidth,
                decoration: BoxDecoration(
                  color: Colors.transparent, // Background color for the progress bar
                  borderRadius: BorderRadius.circular(2.0.h),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: filledWidth,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(177, 240, 65, 1),
                      borderRadius: BorderRadius.circular(2.0.h),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 20.w + filledWidth - 20.w, // Corrected to center the text on the progress bar
                top: -20.h, // Position text above progress bar
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.0.w),
                  color: Colors.transparent,
                  child: Text(
                    '${progress.toInt()}%',
                    style: TextStyle(
                      color: const Color.fromRGBO(177, 240, 65, 1),
                      fontWeight: FontWeight.bold,
                      fontSize: 14.0.sp, // Increased font size for better visibility
                    ),
                  ),
                ),
              ),
            ],
          ),
          Container(
            width: 341.w,
            height: 80.h,
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
            padding: EdgeInsets.all(15.0.h),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(20, 20, 20, 1),
              borderRadius: BorderRadius.circular(10.0.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Early Bird',
                      style:CustomTheme.theme.textTheme.titleMedium
                    ),
                    
                    Text(
                      'Valid for 1 person',
                      style: TextStyle(
                        color: const Color.fromRGBO(177, 240, 65, 1),
                        fontSize: 10.0.sp,
                        fontWeight: FontWeight.w400
                      ),
                    ),
                    
                    Text(
                      'Entry only',
                      style: TextStyle(
                        color: const Color.fromRGBO(255, 255, 255,1),
                        fontSize: 10.0.sp,
                        fontWeight: FontWeight.w300
                      ),
                    ),
                  ],
                ),
                Text(
                  '₹199',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.0.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
