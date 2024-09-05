// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class PriceWidget extends StatelessWidget {
  final  String price;
  const PriceWidget({
    super.key,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45.h,
      width: 48.w,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.all(Radius.circular(10.r))
      ),
      child: Column(
        children: [
            SizedBox(height: 5.h,),
            Text(price,style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w700)),
            Text("Onwards",style: CustomTheme.theme.textTheme.bodyMedium)
        ],
      ),
    );
  }
}
