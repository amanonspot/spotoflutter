import 'dart:ui'; // For BackdropFilter

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GlassmorphicIconButton extends StatelessWidget {
  const GlassmorphicIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 10.w,
      top: 20.h,
      child: Container(
        height: 50.h,
        width: 50.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(0.1), // Adjust the opacity to your preference
              Colors.white.withOpacity(0.3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: Colors.white.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Stack(
          children: [
            // Apply BackdropFilter to the background of the container
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0), // Adjust the blur effect
                child: Container(
                  color: Colors.transparent,
                ),
              ),
            ),
            Center(
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.favorite_border, color: Colors.white, size: 25.0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
