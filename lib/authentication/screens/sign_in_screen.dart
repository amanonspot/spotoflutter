import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/cupertino.dart';

import '../../utils/theme.dart';
import '../bloc/auth_cubit.dart';
import '../bloc/auth_state.dart';
import 'verify_phone_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  static String routeName = '/SignInScreen';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController phoneController = TextEditingController();
  Country selectedCountry = Country(
    phoneCode: "91",
    countryCode: "IN",
    e164Sc: 0,
    geographic: true,
    level: 1,
    name: "India",
    example: "India",
    displayName: "India",
    displayNameNoCountryCode: "IN",
    e164Key: "",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060606),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SafeArea(
                child: Stack(
                  children: [
                    Card(
                      elevation: 25,
                      margin: EdgeInsets.zero,
                      shadowColor: const Color(0xFFA67AEB).withOpacity(0.3),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40.r)),
                      child: Container(
                        height: 284.h,
                        decoration: BoxDecoration(
                            color: const Color(0xFFA67AEB),
                            borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(40.r),
                                bottomLeft: Radius.circular(40.r))),
                      ),
                    ),
                    Container(
                      height: 283.h,
                      decoration: BoxDecoration(
                          // color: const Color(0xFF060606),
                          gradient: LinearGradient(
                              colors: [
                                const Color(0xFF1D1528).withOpacity(1.0),
                                const Color(0xFF060606),
                                const Color(0xFF060606),
                                const Color(0xFF060606),
                                const Color(0xFF060606),
                                const Color(0xFF060606)
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(40.r),
                              bottomLeft: Radius.circular(40.r))),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/auth/bookyourspotlogo.svg',
                            // width: 259.w,
                            height: 14.h,
                            fit: BoxFit.fitWidth,
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/auth/spotologosvg.svg',
                                width: 255.w,
                                height: 68.h,
                                fit: BoxFit.fitWidth,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 25.h,
                    ),
                    Text(
                      "Book your spot at Top Events & Experiences",
                      style: CustomTheme.theme.textTheme.displayLarge?.copyWith(
                          fontSize: 20.sp,
                          color: const Color(0xFFFFFFFF),
                          fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 35.h,
                    ),
                    Text(
                      "Login or Sign up",
                      style: CustomTheme.theme.textTheme.headlineLarge
                          ?.copyWith(color: const Color(0xFFA3A3A3)),
                    ),
                    SizedBox(
                      height: 18.h,
                    ),
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.number,
                      style:
                          CustomTheme.theme.textTheme.headlineLarge?.copyWith(
                        color: const Color(0xFFFFFFFF),
                      ),
                      decoration: InputDecoration(
                        hintText: ' Enter mobile number',
                        hintStyle:
                            CustomTheme.theme.textTheme.displayMedium?.copyWith(
                          color: const Color(0xFFF7F7F7).withOpacity(0.8),
                        ),
                        prefixIcon: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              child: InkWell(
                                onTap: () {
                                  showCountryPicker(
                                      context: context,
                                      countryListTheme:
                                          const CountryListThemeData(
                                        bottomSheetHeight: 550,
                                      ),
                                      onSelect: (value) {
                                        setState(() {
                                          selectedCountry = value;
                                        });
                                      });
                                },
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 4.h),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: const Color(0xFF4C4C4C),
                                        borderRadius:
                                            BorderRadius.circular(6.r)),
                                    width: 70.w,
                                    child: Center(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 10.h),
                                        child: Text(
                                          "${selectedCountry.flagEmoji}  +${selectedCountry.phoneCode}",
                                          style: CustomTheme
                                              .theme.textTheme.displaySmall
                                              ?.copyWith(),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 18.h),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Color(0xff373737)),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Color(0xFF373737)),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    BlocConsumer<AuthCubit, AuthState>(
                      listener: (context, state) {
                        if (state is AuthCodeSentState) {
                          String phoneNumber = phoneController.text.trim();
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => VerifyPhoneNumberScreen(
                                        phoneNumber:
                                            "+${selectedCountry.phoneCode}$phoneNumber",
                                        signup: false,
                                        username: '',
                                      )));
                        }
                      },
                      builder: (context, state) {
                        if (state is AuthLoadingState) {
                          return const Center(
                            child: CupertinoActivityIndicator(),
                          );
                        }

                        return SizedBox(
                          height: 50.h,
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            onPressed: () {
                              String phoneNumber = phoneController.text.trim();
                              // BlocProvider.of<AuthCubit>(context).sendOTP(
                              //     "+${selectedCountry.phoneCode}$phoneNumber");
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          VerifyPhoneNumberScreen(
                                            phoneNumber:
                                                "+${selectedCountry.phoneCode}$phoneNumber",
                                            signup: false,
                                            username: '',
                                          )));
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Continue",
                                  style: CustomTheme
                                      .theme.textTheme.displayLarge
                                      ?.copyWith(),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      height: 18.h,
                    ),
                    Text(
                      "or",
                      style: CustomTheme.theme.textTheme.headlineLarge
                          ?.copyWith(color: const Color(0xFFA3A3A3)),
                    ),
                    SizedBox(
                      height: 18.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/auth/googleicon.png',
                          height: 46.h,
                          width: 50.w,
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        Image.asset(
                          'assets/auth/whatsappicon.png',
                          height: 46.h,
                          width: 50.w,
                        )
                      ],
                    ),
                    SizedBox(
                      height: 65.h,
                    ),
                    Text(
                      "By continuing you agree to our",
                      style: CustomTheme.theme.textTheme.headlineMedium
                          ?.copyWith(
                              color: const Color(0xFFF7F7F7).withOpacity(0.7)),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Terms of service",
                          style:
                              CustomTheme.theme.textTheme.titleMedium?.copyWith(
                            color: const Color(0xFFF7F7F7).withOpacity(0.7),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Text(
                          "privacy policy",
                          style:
                              CustomTheme.theme.textTheme.titleMedium?.copyWith(
                            color: const Color(0xFFF7F7F7).withOpacity(0.7),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Text(
                          "content policy",
                          style:
                              CustomTheme.theme.textTheme.titleMedium?.copyWith(
                            color: const Color(0xFFF7F7F7).withOpacity(0.7),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
