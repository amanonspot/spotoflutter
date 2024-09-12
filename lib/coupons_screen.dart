import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/voucher/screens/voucher_screen.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/widgets/coupons_widget.dart';

class CouponsScreen extends StatelessWidget {
  const CouponsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey key = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Coupons for you",style: CustomTheme.theme.textTheme.displayMedium!.copyWith(fontSize: 18.sp),),
        centerTitle: true,
        leading: SizedBox(
          height: 30.h,
          width: 36.w,
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_left),
          ),
        ),),
        body: Center(
          child: Column(
            children: [
              SizedBox(height: 20.h,),
              Form(
                key: key,
                child: Container(
                  height: 56.h,
                  width: 345.w,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration:  BoxDecoration(
                    color: const Color.fromRGBO(55, 55,55,1),
                    borderRadius: BorderRadius.all(Radius.circular(10.r))
                  ),
                  child: TextFormField(
                    style: CustomTheme.theme.textTheme.displayMedium,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Type coupon code here',
                      hintStyle: CustomTheme.theme.textTheme.displayMedium
                    ),
                  ),
                )),
                SizedBox(height: 20.h,),  
                Container(
                    height: 56.h,
                  width: 345.w,
                  decoration:  BoxDecoration(
                    color: const Color.fromRGBO(166, 122,235,1),
                    borderRadius: BorderRadius.all(Radius.circular(10.r)),
          
                  ),
                  child: ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return const VoucherScreen();
                    }));
                  }, child:  Text("Apply",style: CustomTheme.theme.textTheme.displayLarge,)),
          
            
                ),
                SizedBox(height: 40.h,),
                const CouponsWidget()
            ],
          ),
        ),
    );
  }
}