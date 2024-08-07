// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class FromToWidget extends StatelessWidget {
  final String to;
  final String from;
  const FromToWidget({
    super.key,
    required this.to,
    required this.from,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 30.h,
          width: 32.w,
          decoration: const BoxDecoration(
            color: Color.fromRGBO(241, 241, 241, 1)
          ),
          child: const Icon(Icons.lock_clock),
        ),
        SizedBox(width: 10.w,),
        Text("$from - $to",style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.w400,color: Colors.black),)

      ],
    );
  }
}
