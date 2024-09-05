import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/payment%20methods/widgets/add_card_widget.dart';
import 'package:spoto/attendees/payment%20methods/widgets/payment_card_widget.dart';
import 'package:spoto/utils/theme.dart';

class SelectPaymentMethodScreen extends StatelessWidget {
  const SelectPaymentMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Select Payment Method",style: CustomTheme.theme.textTheme.displayLarge,),
        centerTitle: true,
        leading: SizedBox(
          height: 30.h,
          width: 36.w,
          child: IconButton(onPressed: (){}, icon: const Icon(Icons.arrow_left))),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: Text("RECOMMENDED",style: CustomTheme.theme.textTheme.titleMedium,)),
            SizedBox(height: 38.h,),
            Container(
              height: 293.h,
              width: 361.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10.r))
              ),
              child: Column(
                children: [
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: true,last: false,),
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: false,),
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first:false,last: true,)
                ],
              
              ),
            ),
            SizedBox(height: 38.h,),
            Center(child: Text("PAY LATER",style: CustomTheme.theme.textTheme.titleMedium,)),
            SizedBox(height: 38.h,),
            Container(
              height: 195.h,
              width: 361.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10.r))
              ),
              child: Column(
                children: [
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: true,last: false,),
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: true,),
                
                ],
              
              ),
            ),
            SizedBox(height: 38.h,),
            Center(child: Text("CARDS",style: CustomTheme.theme.textTheme.titleMedium,)),
            SizedBox(height: 20.h,),
             const AddCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',first: true,last: true,),
          Center(child: Text("RECOMMENDED",style: CustomTheme.theme.textTheme.titleMedium,)),
            SizedBox(height: 38.h,),
            Container(
              height: 386.h,
              width: 361.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10.r))
              ),
              child: Column(
                children: [
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: true,last: false,),
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: false,),
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: false,),
                  const AddCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',first: false,last: true),
                ],
              
              ),
            ),
            SizedBox(height: 38.h,),
              Center(child: Text("WALLETS",style: CustomTheme.theme.textTheme.titleMedium,)),
              SizedBox(height: 38.h,),
            Container(
              height: 195.h,
              width: 361.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10.r))
              ),
              child: Column(
                children: [
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: true,last: false,),
                   PaymentCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: true,),
                
                ],
              
              )),
              SizedBox(height: 38.h,),
              Center(child: Text("NETBANKING",style: CustomTheme.theme.textTheme.titleMedium,)),
            SizedBox(height: 20.h,),
             const AddCardWidget(image:'../assets/auth/card.png'
                  , title: 'Personal',first: true,last: true),
              SizedBox(height: 80.h,)
          ],
        ),
      ),
    );
  }
}