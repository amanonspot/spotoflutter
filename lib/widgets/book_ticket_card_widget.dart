import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class BookTicketCardWidget extends StatefulWidget {
  final double progress;
  const BookTicketCardWidget({
    super.key,
    required this.progress,
  });

  @override
  State<BookTicketCardWidget> createState() => _BookTicketCardWidgetState();
}

class _BookTicketCardWidgetState extends State<BookTicketCardWidget> {
  bool isAdded = false;
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final double progressBarWidth = MediaQuery.of(context).size.width * 0.9;
    final double filledWidth = progressBarWidth * (widget.progress / 100);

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
                    '${widget.progress.toInt()}%',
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
            height: 95.h,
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
                      style: CustomTheme.theme.textTheme.titleMedium,
                    ),
                    Row(
                      children: [
                        Text(
                          '₹249',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.0.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 8.w), // Add spacing between prices
                        Text(
                          '₹249',
                          style: TextStyle(
                            color: const Color.fromRGBO(123, 123, 123, 1),
                            fontSize: 10.0.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Valid for 1 person',
                      style: TextStyle(
                        color: const Color.fromRGBO(177, 240, 65, 1),
                        fontSize: 10.0.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      'Details ^',
                      style: TextStyle(
                        color: const Color.fromRGBO(250, 35, 59, 1),
                        fontSize: 10.0.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(
  width: 120.w,
  height: 28.h,
  child: ElevatedButton(
    onPressed: () {
      setState(() {
        if (isAdded) {
          if (quantity > 1) {
            quantity--;
          } else {
            isAdded = false;
          }
        } else {
          isAdded = true;
          quantity = 1; // Reset quantity when added
        }
      });
    },
    child: isAdded
        ? Row(
            children: [
              Flexible(
                child: IconButton(
                  icon: const Icon(Icons.remove, color: Colors.white),
                  onPressed: () {
                    setState(() {
                      if (quantity > 1) {
                        quantity--;
                      } else {
                        isAdded = false;
                      }
                    });
                  },
                  padding: EdgeInsets.zero, // Remove padding
                  constraints: const BoxConstraints(), // Remove constraints
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    '$quantity',
                    style: TextStyle(fontSize: 14.sp, color: Colors.white),
                  ),
                ),
              ),
              Flexible(
                child: IconButton(
                  icon: const Icon(Icons.add, color: Colors.white),
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  padding: EdgeInsets.zero, // Remove padding
                  constraints: const BoxConstraints(), // Remove constraints
                ),
              ),
            ],
          )
        : Text(
            "Add",
            style: TextStyle(fontSize: 14.sp, color: Colors.white),
          ),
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
