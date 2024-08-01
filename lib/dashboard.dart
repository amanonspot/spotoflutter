import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'utils/theme.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final List<String> items = [
    'Short',
    'Medium length',
    'A bit longer text',
    'Much much longer text that should take more space',
    'Tiny',
    'Large enough text to span multiple columns',
    'Small',
    'This is a very long text to see the effect'
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060606),
      body: Column(
        children: [
          SafeArea(
            child: Stack(
              children: [
                Card(
                  elevation: 25,
                  margin: EdgeInsets.zero,
                  shadowColor: Color(0xFFA67AEB).withOpacity(0.3),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40.r)),
                  child: Container(
                    height: 335.h,
                    decoration: BoxDecoration(
                        color: const Color(0xFFA67AEB),
                        borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(40.r),
                            bottomLeft: Radius.circular(40.r))),
                  ),
                ),
                Container(
                  height: 334.h,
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
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 26.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 20.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Bangalore',
                                    style: CustomTheme
                                        .theme.textTheme.displayLarge,
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(top: 4.0.h),
                                    child: SvgPicture.asset(
                                      'assets/auth/downwardarrow.svg',
                                      width: 12.w,
                                      height: 10.07.h,
                                      // fit: BoxFit.fitWidth,
                                    ),
                                  ),
                                ],
                              ),
                              SvgPicture.asset(
                                'assets/auth/profileicon.svg',
                                width: 34.w,
                                height: 34.h,
                                fit: BoxFit.fitWidth,
                              ),
                            ],
                          ),
                        ),
                        TextField(
                          decoration: InputDecoration(
                            fillColor: Colors.white, // Background color
                            filled: true,
                            contentPadding:
                                EdgeInsets.symmetric(vertical: 15.h),
                            hintText: 'Search events...',
                            hintStyle: CustomTheme.theme.textTheme.displayMedium
                                ?.copyWith(color: const Color(0xFF161616)),
                            prefixIcon: SvgPicture.asset(
                              'assets/auth/searchicon.svg',
                              width: 18.02.w,
                              height: 18.02.h,
                              fit: BoxFit.scaleDown,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  color: Colors
                                      .transparent), // Border color when enabled
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 50.h,
                        ),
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
                ),
              ],
            ),
          ),
          SizedBox(
            height: 35.h,
          ),
          Text(
            'What are you looking for?',
            style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
          ),
          SizedBox(
            height: 35.h,
          ),
          SvgPicture.asset(
            'assets/auth/spotifybanner.svg',
            width: 347.w,
            height: 93.h,
            fit: BoxFit.fitWidth,
          ),
          SizedBox(
            height: 35.h,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Flow(
                    delegate: FlowMenuDelegate(),
                    children: items.map((item) {
                      return Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Text(
                          item,
                          style: TextStyle(fontSize: 16),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FlowMenuDelegate extends FlowDelegate {
  @override
  void paintChildren(FlowPaintingContext context) {
    double x = 0.0;
    double y = 0.0;

    for (int i = 0; i < context.childCount; i++) {
      final childSize = context.getChildSize(i);
      if (x + childSize!.width > context.size.width) {
        x = 0.0;
        y += childSize.height;
      }
      context.paintChild(i, transform: Matrix4.translationValues(x, y, 0.0));
      x += childSize.width;
    }
  }

  @override
  bool shouldRepaint(FlowMenuDelegate oldDelegate) => false;
}
