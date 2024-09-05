import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermsAndConditionsWidget extends StatelessWidget {
  const TermsAndConditionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170.h,
      width: 341.w,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(20, 20, 20, 1),
        borderRadius: BorderRadius.all(Radius.circular(10.r)),
      ),
      child: Column(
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
          Center(
            child: Text(
              "Read all T&C",
              style: TextStyle(
                color: const Color.fromRGBO(250, 35, 59, 1),
                fontSize: 12.0.sp,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsRow({required IconData icon, required String text}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color.fromRGBO(166, 122, 235, 1),
            size: 10.w, // Use ScreenUtil to adjust icon size
          ),
          SizedBox(width: 10.w), // Spacing between icon and text
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: const Color.fromRGBO(166, 166, 166, 1),fontSize: 12.sp),
            ),
          ),
        ],
      ),
    );
  }
}
