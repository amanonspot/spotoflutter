import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../utils/theme.dart';
import 'sign_in_screen.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // SizedBox(
            //     height: 640.h,
            //     width: double.maxFinite,
            //     child: const FadingBlurImage(
            //       imageUrl: 'assets/auth/realest1.png',
            //     )),
            Stack(
              children: [
                Container(
                  height: 301.h,
                  decoration: BoxDecoration(
                      color: const Color(0xFFA67AEB),
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(40.r),
                          bottomLeft: Radius.circular(40.r))),
                ),
                Container(
                  height: 300.h,
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(40.r),
                          bottomLeft: Radius.circular(40.r))),
                ),
              ],
            ),
            SizedBox(
              height: 340.h,
            ),
            Text(
              'Log in',
              style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                  fontSize: 28.sp,
                  color: const Color(0xFF000000).withOpacity(0.88),
                  fontWeight: FontWeight.bold),
            ),
            InkWell(
              onTap: () {
                GoRouter.of(context).push(SignInScreen.routeName);
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.all(Radius.circular(32.r)),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Image.asset(
                        //   'assets/auth/landingphoneicon.png',
                        //   height: 15.83.h,
                        //   width: 15.83.w,
                        // ),
                        Text(
                          "Continue with Phone ",
                          style: CustomTheme.theme.textTheme.labelLarge
                              ?.copyWith(
                                  fontSize: 15.sp,
                                  color: const Color(0xFFFFFFFF)),
                        ),
                        const SizedBox()
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class FadingBlurImage extends StatelessWidget {
  final String imageUrl;

  const FadingBlurImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          imageUrl,
          fit: BoxFit.cover,
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 150.h, // Adjust the height of the blurred area
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.white,
                  Colors.white.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
