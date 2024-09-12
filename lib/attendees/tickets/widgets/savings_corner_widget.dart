import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class SavingsCornerWidget extends StatelessWidget {
  const SavingsCornerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:52.h,
      width: 341.w,
      decoration: BoxDecoration(
        color:const Color.fromRGBO(20, 20, 20, 1),
        borderRadius: BorderRadius.all(Radius.circular(10.r))
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(height: 24.h,width:24.w ,'./assets/attendies/discount 1.png'),
              SizedBox(width: 10.w,),
              Text("View all coupons",style: CustomTheme.theme.textTheme.titleMedium,)
            ],

          ),
          IconButton(onPressed: (){}, icon: const Icon(Icons.arrow_right))
        ],
      ),
    );
  }
}