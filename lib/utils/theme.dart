import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

//Theme data to be updated once Designs are ready
class CustomTheme {
  static ThemeData get theme {
    return ThemeData.light().copyWith(
      //Primary Theme Data
      primaryColor: const Color(0xFF2E2D2D),
      primaryColorLight: Colors.white,
      primaryColorDark: Colors.black,
      //App Bar theme
      appBarTheme: AppBarTheme(
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        foregroundColor: Colors.black,
        titleTextStyle: GoogleFonts.montserrat(
          fontSize: 20.sp,
          color: Colors.black,
          // App Bar Text style
        ),
      ),
      //Scaffold Theme Data
      scaffoldBackgroundColor: const Color(0xFFF5F5F5), //3
      textTheme: TextTheme(
        displayLarge: GoogleFonts.montserrat(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: const Color(0xffFFFFFF),
        ),
        displayMedium: GoogleFonts.montserrat(
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
          color: const Color(0xffFFFFFF),
        ),
        displaySmall: GoogleFonts.montserrat(
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          color: const Color(0xffFFFFFF),
        ),
        headlineLarge: GoogleFonts.montserrat(
          fontSize: 14.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w600,
        ),
        headlineMedium: GoogleFonts.montserrat(
          fontSize: 14.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w500,
        ),
        headlineSmall: GoogleFonts.montserrat(
          fontSize: 14.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w400,
        ),
        titleLarge: GoogleFonts.montserrat(
          fontSize: 12.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w600,
        ),
        titleMedium: GoogleFonts.montserrat(
          fontSize: 12.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w500,
        ),
        titleSmall: GoogleFonts.montserrat(
          fontSize: 12.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w400,
        ),
        labelLarge: GoogleFonts.montserrat(
          fontSize: 10.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w600,
        ),
        labelMedium: GoogleFonts.montserrat(
          fontSize: 10.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w500,
        ),
        labelSmall: GoogleFonts.montserrat(
          fontSize: 10.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w300,
        ),
        bodyLarge: GoogleFonts.montserrat(
          fontSize: 8.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: GoogleFonts.montserrat(
          fontSize: 8.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w500,
        ),
        bodySmall: GoogleFonts.montserrat(
          fontSize: 8.sp,
          color: const Color(0xffFFFFFF),
          fontWeight: FontWeight.w300,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(
            const Color(0xFFA67AEB),
          ),
          foregroundColor: MaterialStateProperty.all<Color>(
            const Color(0xFFFFFFFF),
          ),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.0.r),
            ),
          ),
          textStyle: MaterialStateProperty.all<TextStyle>(
            GoogleFonts.montserrat(
              fontSize: 16.sp,
              color: const Color(0xFFFFFFFF),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: const Color(0xffFFFFFF),
        selectedLabelStyle: GoogleFonts.montserrat(
          fontSize: 8.sp,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF388087),
        ),
        unselectedLabelStyle: GoogleFonts.montserrat(
          fontSize: 8.sp,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF7E7E7E),
        ),
        selectedItemColor: const Color(0xFF388087),
        unselectedItemColor: const Color(0xFF7E7E7E),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
    );
  }
}
