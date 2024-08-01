import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:timer_button/timer_button.dart';

import '../../tabs/tab1.dart';
import '../../utils/theme.dart';
import '../../utils/snackbar.dart';
import '../bloc/auth_cubit.dart';
import '../bloc/auth_state.dart';

class VerifyPhoneNumberScreen extends StatefulWidget {
  const VerifyPhoneNumberScreen(
      {super.key,
      required this.phoneNumber,
      required this.signup,
      required this.username});
  final String phoneNumber;
  final bool signup;
  final String username;

  @override
  State<VerifyPhoneNumberScreen> createState() =>
      _VerifyPhoneNumberScreenState();
}

class _VerifyPhoneNumberScreenState extends State<VerifyPhoneNumberScreen> {
  TextEditingController otpController = TextEditingController();
  String? otpCode;
  int _timeLeft = 20; // Initial time left
  bool _isTimerRunning = true; // Set initial state to true

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  void startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          if (_timeLeft > 0) {
            _timeLeft--;
          } else {
            _isTimerRunning = false;
          }
        });
      }
      if (_isTimerRunning) {
        startTimer();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060606),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "Login with OTP",
                style: CustomTheme.theme.textTheme.displayMedium
                    ?.copyWith(fontSize: 18.sp),
              ),
              SizedBox(
                height: 65.h,
              ),
              SizedBox(
                width: 310.w,
                child: Text(
                  "To confirm your email address please enter the OTP sent to your phone ${widget.phoneNumber}",
                  style: CustomTheme.theme.textTheme.headlineMedium?.copyWith(
                      color: const Color(0xFFA8A8A8).withOpacity(0.8)),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Pinput(
                length: 4,
                showCursor: true,
                defaultPinTheme: PinTheme(
                  width: 55.w,
                  height: 54.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFFFF).withOpacity(0.04),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: const Color(0xFF373737),
                    ),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 55.w,
                  height: 54.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFFFF).withOpacity(0.04),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: const Color(0xFF373737),
                    ),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onCompleted: (value) {
                  setState(() {
                    otpCode = value;
                  });
                },
              ),
              SizedBox(
                height: 56.h,
              ),
              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthCodeVerifiedState) {
                    GoRouter.of(context).go(Tab1.routeName);
                  } else if (state is AuthNewUserState) {
                    // GoRouter.of(context).go(SignUpScreen.routeName);
                  } else if (state is AuthErrorState) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.red,
                      content: Text(state.error),
                      duration: const Duration(milliseconds: 2000),
                    ));
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoadingState) {
                    return const Center(
                      child: CupertinoActivityIndicator(),
                    );
                  }

                  return SizedBox(
                    height: 48.h,
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      onPressed: () {
                        if (otpCode != null && otpCode?.length == 4) {
                          // BlocProvider.of<AuthCubit>(context).verifyOTP(
                          //   otpCode.toString(),
                          // );
                          GoRouter.of(context).go(Tab1.routeName);
                        } else {
                          showSnackBar(context, "Enter 4-Digit code");
                        }
                      },
                      child: Text(
                        "Login",
                        style: CustomTheme.theme.textTheme.displayLarge
                            ?.copyWith(),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(
                height: 25.h,
              ),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50.h,
                      child: ElevatedButton(
                          onPressed: () {},
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(
                              Color(0xFF060606),
                            ),
                            foregroundColor: MaterialStateProperty.all<Color>(
                              const Color(0xFFFFFFFF),
                            ),
                            side: MaterialStateProperty.all<BorderSide>(
                                const BorderSide(color: Color(0xFFA67AEB))),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0.r),
                              ),
                            ),
                          ),
                          child: Text(
                            'Resend link',
                            style: CustomTheme.theme.textTheme.displayLarge
                                ?.copyWith(),
                          )),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 15.h,
              ),
              Text(
                "OTP will be valid for 10 mins only!",
                style: CustomTheme.theme.textTheme.titleMedium?.copyWith(),
              ),
              // Center(
              //     child: TimerButton.builder(
              //   timeOutInSeconds: 20,
              //   onPressed: () {
              //     setState(() {
              //       _timeLeft = 20;
              //       _isTimerRunning = true;
              //     });
              //     // BlocProvider.of<AuthCubit>(context).resendOTP(widget.phoneNumber);
              //     startTimer();
              //   },
              //   builder: (context, timeLeft) {
              //     return _isTimerRunning
              //         ? Row(
              //             mainAxisAlignment: MainAxisAlignment.center,
              //             children: [
              //               Text(
              //                 "Resend code in ",
              //                 style: TextStyle(
              //                     fontSize: 15.sp,
              //                     fontWeight: FontWeight.normal),
              //               ),
              //               Text(
              //                 "0:$_timeLeft",
              //                 style: TextStyle(
              //                     fontSize: 15.sp,
              //                     fontWeight: FontWeight.normal,
              //                     color: const Color(0xFF188679)),
              //               ),
              //             ],
              //           )
              //         : Text(
              //             'Resend',
              //             style: TextStyle(
              //                 fontSize: 15.sp, fontWeight: FontWeight.normal),
              //           );
              //   },
              // ))
            ],
          ),
        ),
      ),
    );
  }
}
