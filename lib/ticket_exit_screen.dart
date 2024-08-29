import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class TicketExitScreen extends StatelessWidget {
  const TicketExitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
          child: Container(
            height: 206.h,
            width: 341.w,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(22, 22, 22, 1),
              borderRadius: BorderRadius.all(Radius.circular(26.r)),
              border: Border(top: BorderSide(width: 0.w),bottom:BorderSide(width: 0.h,color: const Color.fromRGBO(166,122, 235, 1) , 
                            ),              left: BorderSide(width: 1.5.w),right: BorderSide(width: 0.h))
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
               
                Image.asset('assets/auth/ticket.png',height: 52.94.h,width: 52.94.w,),
                Text('Don’t miss out this opportunity!',style: CustomTheme.theme.textTheme.headlineLarge,),
                Text('Continue to checkout',style: CustomTheme.theme.textTheme.labelLarge!.copyWith(color: const Color.fromRGBO(166,122, 235, 1)),),
                Text('Leave Cart',style:CustomTheme.theme.textTheme.titleMedium,)
              ],
            ),
          ),
      ),
    );
  }
}