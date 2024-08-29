import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/attendees/payment%20methods/widgets/add_card_widget.dart';
import 'package:spoto/attendees/payment%20methods/widgets/payment_card_widget.dart';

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
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: true,last: false,),
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: false,),
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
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
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: true,last: false,),
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: true,),
                
                ],
              
              ),
            ),
            SizedBox(height: 38.h,),
            Center(child: Text("CARDS",style: CustomTheme.theme.textTheme.titleMedium,)),
            SizedBox(height: 20.h,),
             const AddCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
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
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: true,last: false,),
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: false,),
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: false,),
                  const AddCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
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
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: true,last: false,),
                   PaymentCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',additionalText: '****4466 | Secured',first: false,last: true,),
                
                ],
              
              )),
              SizedBox(height: 38.h,),
              Center(child: Text("NETBANKING",style: CustomTheme.theme.textTheme.titleMedium,)),
            SizedBox(height: 20.h,),
             const AddCardWidget(image:'https://s3-alpha-sig.figma.com/img/a2c0/781b/04ed158e1bf278466553be04f5efb1aa?Expires=1724630400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=hDDOAgzgAQoGrS7twxaaGgagb-YuSlMsxwG9cOnuTLVwEdHy14jD3YM1Q6Yo0h-KronSnNHHP3nHnYgX9C8X-hsrPVkXgapPFpA9ctcrBzUQq~o9zyoYwLe~n1jxNwH1EO1AIeUITxHP4iHrwCBj5L5IwE8XGiDxszehDPphkwqszfptm9YK4ywRp25f~tdhS9cuFpPIqNzF-tlSe~ZCPWdFCs~wSnwlgmTJJ2kBaqmoEQnnuAoqhU3Lh1Lp~qkxyTqoBJhDcbd8eSJ5g8TgQknMO4MklhDUFvfp8SRkLc0lyHcUBoJmwMOXK0zIVi7apyfxvL56G2FK2oe8vAlYVQ__'
                  , title: 'Personal',first: true,last: true),
          ],
        ),
      ),
    );
  }
}