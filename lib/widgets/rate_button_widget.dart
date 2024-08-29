import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/widgets/experience_card_widget.dart';

class RateButtonWidget extends StatefulWidget {
  const RateButtonWidget({super.key});

  @override
  State<RateButtonWidget> createState() => _RateButtonWidgetState();
}

class _RateButtonWidgetState extends State<RateButtonWidget> {
  @override
  Widget build(BuildContext context) {
     final GlobalKey key = GlobalKey<FormState>();
    return SizedBox(
      height: 33.53.h,
      width: 110.w,
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            // Show Bottom Sheet when the button is pressed
            showModalBottomSheet(
              context: context,
              builder: (context) {
                int selectedIndex = -1; // Initialize selectedIndex
        
                return SingleChildScrollView(
                  child: StatefulBuilder(
                    builder: (BuildContext context, StateSetter setState) {
                      return Container(
                          decoration: BoxDecoration(
                              color: const Color.fromRGBO(6, 6, 6, 1),
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10.r),
                                  topRight: Radius.circular(10.r),
                                  bottomLeft: Radius.circular(0.r),
                                  bottomRight: Radius.circular(0.r))),
                          padding:  EdgeInsets.symmetric(horizontal: 16.0.w),
                          height: 564.h,
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Center(
                                  child: CircleAvatar(
                                    radius: 58.r,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Rate your experience with ',
                                      style:
                                          CustomTheme.theme.textTheme.titleMedium,
                                    ),
                                    Text(
                                      'IKYC Club',
                                      style:
                                          CustomTheme.theme.textTheme.displayLarge,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10.0.h),
                               
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: List.generate(5, (index) {
                                    return IconButton(
                                      onPressed: () {
                                        setState(() {
                                          if (index == selectedIndex) {
                                            selectedIndex == -1;
                                          } else {
                                            selectedIndex = index;
                                          }
                                        });
                                      },
                                      icon: Icon(
                                        index <= selectedIndex
                                            ? Icons.star
                                            : Icons.star_border,
                                        size: 32.w,
                                        color: Colors.amber,
                                      ),
                                    );
                                  }),
                                ),
                                Center(
                                  child: Text(
                                    'Great what did you like the  most?',
                                    style: CustomTheme.theme.textTheme.headlineMedium,
                                  ),
                                ),
                                Center(
                                  child: Wrap(
                                    spacing: 2.0.w,
                                                            
                                    runSpacing:
                                        15.0.h, // Vertical spacing between cards
                                    children: const [
                                      ExperienceCardWidget(title: 'Food'),
                                      ExperienceCardWidget(title: 'Price'),
                                      ExperienceCardWidget(title: 'Experience'),
                                      ExperienceCardWidget(title: 'Music'),
                                      ExperienceCardWidget(
                                          title: 'Customer Engagement'),
                                      ExperienceCardWidget(title: 'DJ')
                                    ],
                                  ),
                                ),
                                SizedBox(height: 20.h,),
                                 Text('Add Custom keyword',style: CustomTheme.theme.textTheme.headlineLarge,),
                                SizedBox(height: 10.h,),
                                Form(
                  key: key,
                  child: Container(
                    height: 44.h,
                    width: 345.w,
                    decoration:  BoxDecoration(
                      color: const Color.fromRGBO(55, 55,55,1),
                      borderRadius: BorderRadius.all(Radius.circular(10.r))
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        
                        style: CustomTheme.theme.textTheme.displayMedium!.copyWith(decoration: TextDecoration.none),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Type coupon code here',
                          hintStyle: CustomTheme.theme.textTheme.displayMedium
                        ),
                      ),
                    ),
                  )),
                                SizedBox(height: 20.0.h),
                                Container(
                                  height: 50.h,
                                  width: 345.w,
                                  decoration:  BoxDecoration(
                                    color: const Color.fromRGBO(166, 122, 235, 1),
                                    borderRadius: BorderRadius.all(Radius.circular(10.r))
                                  ),
                          
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(context); // Close the BottomSheet
                                    },
                                    child:  Text('Submit & proceed',style: CustomTheme.theme.textTheme.displayLarge,),
                                  ),
                                )
                              ]));
                    },
                  ),
                );
              },
            );
          },
          child: SizedBox(
            height: 12.04.h,
            width: 74.35.w,
            child: Row(
              children: [
                SizedBox(width: 10.w,),
                Text(
                  "Rate Us",
                  style: CustomTheme.theme.textTheme.labelLarge,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
