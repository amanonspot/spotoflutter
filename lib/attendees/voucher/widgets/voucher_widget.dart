import 'dart:ui'; // Import for BackdropFilter and ImageFilter

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class VoucherWidget extends StatefulWidget {
  const VoucherWidget({super.key});

  @override
  State<VoucherWidget> createState() => _VoucherWidgetState();
}

class _VoucherWidgetState extends State<VoucherWidget> {
  bool _showImage = false; // Flag to show or hide the image

  void _showBottomSheet() {
    setState(() {
      _showImage = true; // Show the image when the bottom sheet is opened
    });

    showModalBottomSheet(
      context: context,
      isDismissible: true, // Allow the user to dismiss the bottom sheet
      builder: (BuildContext context) {
        return SingleChildScrollView(
          child: Container(
            height: 369.h, // Adjust the height as needed
            decoration: const BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h,),
                  Center(
                    child: Text(
                      "Coupon Details",
                      style: CustomTheme.theme.textTheme.displayLarge,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'About Rapido',
                    style: CustomTheme.theme.textTheme.titleLarge,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'India’s largest bike taxi app',
                    style: CustomTheme.theme.textTheme.labelSmall,
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black, // Background color
                          borderRadius: BorderRadius.circular(8.0), // Rounded corners
                        ),
                        child: const DashedBorderText(
                          text: 'SPOTO2024Z123',
                        ),
                      ),
                      Container(
                        height: 24.h,
                        width: 76.w,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color.fromRGBO(166, 122, 235, 1),
                            width: .5.w,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'Tap to Copy',
                            style: CustomTheme.theme.textTheme.labelMedium!.copyWith(
                              color: const Color.fromRGBO(166, 122, 235, 1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  const Divider(),
                  SizedBox(height: 10.h),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildTermsRow(
                        icon: Icons.play_arrow,
                        text:
                            "Join us for an electrifying night of beats and more rhythms at our college DJ evening.",
                      ),
                      _buildTermsRow(
                        icon: Icons.play_arrow,
                        text:
                            "Join us for an electrifying night of beats and more rhythms at our college DJ evening.",
                      ),
                      _buildTermsRow(
                        icon: Icons.play_arrow,
                        text:
                            "Join us for an electrifying night of beats and more rhythms at our college DJ evening.",
                      ),
                     
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ).whenComplete(() {
      setState(() {
        _showImage = false; // Hide the image when the bottom sheet is closed
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center, // Aligns children at the center of the stack
      children: [
        // Apply a blur effect when _showImage is true
        if (_showImage)
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
            child: Container(
              color: Colors.black.withOpacity(0.1), // Slight dark overlay
            ),
          ),
        // Main Voucher Container
        Container(
          width: 295.w,
          decoration: BoxDecoration(
            color: const Color.fromRGBO(177, 240, 65, 1),
            borderRadius: BorderRadius.all(Radius.circular(10.r)),
            border: Border.all(color: Colors.black26),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      './assets/auth/spotologopng.png',
                      height: 45.h,
                      width: 60.w,
                    ),
                    Image.asset(
                      './assets/attendies/coins.png',
                      height: 54.h,
                      width: 54.w,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 39.h,
                      width: 144.w,
                      child: Text(
                        "Get 20% Off on your first ride!",
                        style: CustomTheme.theme.textTheme.headlineMedium,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _showBottomSheet,
                      child: Text(
                        "Redeem",
                        style: CustomTheme.theme.textTheme.labelLarge,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Conditionally display the image on top of the other content
        if (_showImage)
          Positioned(
            top: 20.h,
            child: Container(
              height: 140.h,
              width: 189.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: Colors.white,
              ),
              // Semi-transparent background for focus
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      './assets/auth/rapido_logo.png',
                      height: 44.27.h,
                      width: 60.w,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'Rapido',
                      style: CustomTheme.theme.textTheme.titleLarge!
                          .copyWith(color: Colors.black),
                    ),
                    Text(
                      'Upto 10% off on your first ride',
                      style: CustomTheme.theme.textTheme.labelLarge!
                          .copyWith(color: Colors.black),
                    ),
                    Text(
                      'Valid till 30th July 2024',
                      style: CustomTheme.theme.textTheme.labelSmall!
                          .copyWith(color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// Rest of the code remains the same...

class DashedBorderText extends StatelessWidget {
  final String text;

  const DashedBorderText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24.h, // Updated height to 24px
      width: 116.w, // Updated width to 116px
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: DashedBorderPainter(),
            ),
          ),
          Center(
            child: Text(
              text,
              style: CustomTheme.theme.textTheme.labelLarge,
            ),
          ),
        ],
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = const Color.fromRGBO(89, 89, 89, 1) // Updated dashed border color
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    double dashWidth = 5.0;
    double dashSpace = 3.0;

    // Draw top border
    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }

    // Draw bottom border
    startX = 0;
    while (startX < size.width) {
      canvas.drawLine(
          Offset(startX, size.height), Offset(startX + dashWidth, size.height), paint);
      startX += dashWidth + dashSpace;
    }

    // Draw left border
    double startY = 0;
    while (startY < size.height) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashWidth), paint);
      startY += dashWidth + dashSpace;
    }

    // Draw right border
    startY = 0;
    while (startY < size.height) {
      canvas.drawLine(Offset(size.width, startY),
          Offset(size.width, startY + dashWidth), paint);
      startY += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

Widget _buildTermsRow({required IconData icon, required String text}) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center, // Center alignment for both icon and text
      children: [
        Icon(
          icon,
          color: const Color.fromRGBO(166, 122, 235, 1),
          size: 14.w, // Adjusted icon size to center properly
        ),
        SizedBox(width: 10.w), // Spacing between icon and text
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2), // Minor padding adjustment for alignment
            child: Text(
              text,
              style: TextStyle(
                color: const Color.fromRGBO(166, 166, 166, 1),
                fontSize: 12.sp,
              ),
            ),
          ),
        ),
        SizedBox(height:30.h,)
      ],
    ),
  );
}
