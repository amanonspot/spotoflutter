import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/payment%20methods/screens/select_payment_method_screen.dart';
import 'package:spoto/utils/theme.dart';

class CouponsWidget extends StatelessWidget {
  const CouponsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 295.w,
      height: 123.h,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(177, 240, 65, 1),
        borderRadius: BorderRadius.all(Radius.circular(10.r)),
        border: const Border(bottom: BorderSide())
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                
                Image.asset('assets/auth/rapido_logo.png',height: 45.h,width:  60.w,),
                Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.copy,size: 10.h,color: const Color.fromRGBO(166, 122, 235, 1),), 
                        Text("Copy",style: CustomTheme.theme.textTheme.labelLarge!.copyWith(color: Colors.black),)
                      ],
                    ),
                    Text("SPOTO50",style: CustomTheme.theme.textTheme.headlineLarge!.copyWith(color: Colors.black),)
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 39.h,
                  width: 144.w,
                  child: Text("Get 20% Off on your first ride!",style: CustomTheme.theme.textTheme.headlineMedium,),
                ),
                Container(
                  height: 24.h,
                  width:110.w,
                  margin:EdgeInsets.only(right: 3.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(4.r))
                  ),
                  child: ElevatedButton(onPressed: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context){
                      return const SelectPaymentMethodScreen();
                    }));
                  },
                   child: Text("Avail Now",style: CustomTheme.theme.textTheme.labelLarge,)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}