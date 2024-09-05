import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../authentication/screens/eventcreationscreen.dart';
import '../utils/theme.dart';
import '../widgets/event_card_widget.dart';

class VendorDashboard extends StatefulWidget {
  const VendorDashboard({super.key});

  @override
  State<VendorDashboard> createState() => _VendorDashboardState();
}

class _VendorDashboardState extends State<VendorDashboard> {
  final PageController _pageController =
      PageController(initialPage: 1, viewportFraction: 0.75);
  final int _itemCount = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060606),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(
                      'assets/auth/profileicon.svg',
                      width: 34.w,
                      height: 34.h,
                      fit: BoxFit.fitWidth,
                    ),
                    SvgPicture.asset(
                      'assets/auth/optionsicon.svg',
                      width: 24.w,
                      height: 24.h,
                      fit: BoxFit.fitWidth,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, Prathap',
                      style: CustomTheme.theme.textTheme.displayLarge
                          ?.copyWith(fontSize: 22.sp),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Container(
                      height: 34.h,
                      width: 116.w,
                      decoration: BoxDecoration(
                        color: const Color(0xFFA67AEB),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Center(
                        child: TextButton(
                            onPressed: () {
                              Navigator.of(context, rootNavigator: true).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const EventCreationScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'Create Event ',
                              style: CustomTheme.theme.textTheme.titleLarge
                                  ?.copyWith(),
                            )),
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    Text(
                      'Insights',
                      style:
                          CustomTheme.theme.textTheme.displayLarge?.copyWith(),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    Container(
                      height: 266.h,
                      width: 347.w,
                      decoration: BoxDecoration(
                          color: const Color(0xFFFFFFFF).withOpacity(0.04),
                          border: Border.all(color: const Color(0xFF373737)),
                          borderRadius: BorderRadius.circular(10.r)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // const SizedBox(),
                                Text(
                                  'Stats',
                                  style: CustomTheme
                                      .theme.textTheme.headlineLarge
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                SizedBox(
                                  height: 30.h,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    stats('₹60K', 'Total earnings'),
                                    stats('200', 'Tickets Sold'),
                                    stats('50', 'Coupons'),
                                  ],
                                )
                              ],
                            ),
                          ),
                          Divider(
                            color: Color(0xFF595959).withOpacity(0.5),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    stats('4.7', 'Overall ratings'),
                                    stats('12K', '30-day earnigs'),
                                    stats('20', 'Cancellations'),
                                  ],
                                ),
                                SizedBox(
                                  height: 30.h,
                                ),
                                Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      'View details',
                                      style: CustomTheme
                                          .theme.textTheme.labelMedium
                                          ?.copyWith(
                                              color: const Color(0xFFA67AEB)),
                                    ))
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    Text(
                      'Your events',
                      style:
                          CustomTheme.theme.textTheme.displayLarge?.copyWith(),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    Container(
                      height: 32.h,
                      width: Size.infinite.width,
                      margin: EdgeInsets.only(left: 0.w, top: 8.h),
                      child: ListView.builder(
                          itemCount: 5,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              child: Container(
                                alignment: Alignment.center,
                                height: 32.h,
                                width: 94.w,
                                margin: EdgeInsets.only(right: 16.w),
                                decoration: BoxDecoration(
                                    color: const Color.fromRGBO(22, 22, 22, 1),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10.r)),
                                    border: Border(
                                        bottom: BorderSide(
                                      color: const Color.fromRGBO(
                                          166, 122, 235, 1),
                                      width: 1.5.w,
                                    ))),
                                child:
                                    const Center(child: Text("Comedy Clubs")),
                              ),
                            );
                          }),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    SizedBox(
                      height: 350.h, // Set a specific height for the ListView
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: _itemCount,
                        itemBuilder: (context, index) {
                          return AnimatedBuilder(
                            animation: _pageController,
                            builder: (context, child) {
                              double scale = 1.0;
                              if (_pageController.position.haveDimensions) {
                                scale = _pageController.page! - index;
                                scale =
                                    (1 - (scale.abs() * 0.3)).clamp(0.0, 1.0);
                              }
                              return Center(
                                child: SizedBox(
                                  height:
                                      Curves.easeOut.transform(scale) * 350.h,
                                  width:
                                      Curves.easeOut.transform(scale) * 266.w,
                                  child: child,
                                ),
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2.w), // Adjust the spacing
                              child: const EventCardWidget(
                                eventName: 'Event Name',
                                eventDate: '24 June - 2024',
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Center(
                      child: SmoothPageIndicator(
                        controller: _pageController, // PageController
                        count: _itemCount,
                        effect: SlideEffect(
                            spacing: 8.0,
                            dotWidth: 4.0.w,
                            dotHeight: 4.0.w,
                            paintStyle: PaintingStyle.stroke,
                            strokeWidth: 1.5.w,
                            dotColor: Colors.grey,
                            activeDotColor: const Color(0xffAAEB05)),
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    Text(
                      'Sell more and earn more',
                      style:
                          CustomTheme.theme.textTheme.displayLarge?.copyWith(),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    sellmore(
                        'assets/auth/sellmorelogo.svg',
                        'Sell more with Spotto collab',
                        'Maximize your outreach with our intuitive email marketing tool. Design stunning emails.'),
                    SizedBox(
                      height: 20.h,
                    ),
                    sellmore(
                        'assets/auth/getsponsorshiplogo.svg',
                        'Get sponsorships in one click',
                        'Reach your customers instantly with our powerful WhatsApp marketing tool.'),
                    SizedBox(
                      height: 20.h,
                    ),
                    sellmore(
                        'assets/auth/manageteamlogo.svg',
                        'Manage team and box office',
                        'Amplify your earnings with our comprehensive affiliate marketing tool and grow with us.'),
                    SizedBox(
                      height: 20.h,
                    ),
                    sellmore('assets/auth/completekyclogo.svg', 'Complete KYC',
                        'Amplify your earnings with our comprehensive affiliate marketing tool and grow with us.'),
                    SizedBox(
                      height: 20.h,
                    ),
                    sellmore(
                        'assets/auth/addcouponslogo.svg',
                        'Add coupons and rewards',
                        'Amplify your earnings with our comprehensive affiliate marketing tool and grow with us.'),
                    SizedBox(
                      height: 80.h,
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget stats(String title, value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
        ),
        Text(
          value,
          style: CustomTheme.theme.textTheme.titleSmall
              ?.copyWith(fontWeight: FontWeight.w300),
        )
      ],
    );
  }

  Widget sellmore(String svgtext, title, description) {
    return Container(
      height: 95.h,
      width: 345.w,
      decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF).withOpacity(0.04),
          border: Border.all(color: const Color(0xFF373737)),
          borderRadius: BorderRadius.circular(10.r)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SvgPicture.asset(
            svgtext,
            height: 22.03.h,
            width: 24.w,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: CustomTheme.theme.textTheme.titleMedium?.copyWith(),
              ),
              SizedBox(
                width: 250.w,
                child: Text(
                  description,
                  style: CustomTheme.theme.textTheme.labelSmall?.copyWith(),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
