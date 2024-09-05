import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/widgets/coupons_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/event_details_card_widget.dart';

class AllTicketsMainWidget extends StatelessWidget {
  const AllTicketsMainWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 676.h,
      width: 319.w,
      margin: EdgeInsets.symmetric(horizontal: 37.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          
          Image.network(
            height:242.h ,
            width: 291.w,
            'https://s3-alpha-sig.figma.com/img/091f/5752/394c6d43195d598e841f31214efc7d4a?Expires=1724025600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=dGjcge95ACMySIEdQJG1ACXeRXpdshkWnyyKylCQNe1ZRcE9KTVLBLt-2kk6OY2eIaJbgDZiWOZ~EwnSRT9WMOyGTaRr1d2eTd7uvM0B~Wwaw6R5Fn7SUZTHnqaCvN8FQnyY08ywtcMIbkk4Un6R-q0s0~QrKv2K~oWPogH0p6oO-9c-Wip~KyYzfsABhc4vJSrgueOq9Z0xGMEMqdQf8NvQ02oycdKsHx-RX9s1LZyNTSqW5zKT6fSjfddbr0UyTQzQlfPADPYHkCzhcT94GyHbu8P68ADFaqWt51L036rEHq5syoxcGTG8FsKVfQCFQ~Tckw4jo4QOtvjmiuPSJQ__'),
          const EventDetailsCardWidget(eventName: 'Jazz DJ Session', date: '11th june - 2024',
           time: '7:30 PM', address: 'Belandur, near outer ring road, Bengaluru 560058'),

           const CouponsWidget()
        ],
      ),
    );
  }
}