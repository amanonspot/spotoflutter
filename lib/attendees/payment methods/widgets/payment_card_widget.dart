// ignore_for_file: public_member_api_docs, sort_constructors_first
import  'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class PaymentCardWidget extends StatelessWidget {
  final String  image;
  final String title;
 String ? additionalText ;
 final bool first;
 final bool last;
  PaymentCardWidget({
    super.key,
    required this.image,
    required this.title,
    required this.additionalText,
    required this.first,
    required this.last,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 96.h,
      width: 361.w,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(22, 22, 22, 1),
        borderRadius: BorderRadius.vertical(top:first ==true ?  Radius.circular(10.r) :Radius.circular(0.r) 
        ,
        bottom: last ==true ?  Radius.circular(10.r) :Radius.circular(0.r)) 
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height:38.h ,
              width: 66.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(4.r)),
                border: Border.all(width: 1.w,color: const Color.fromRGBO(208,208, 208, 1))
              ),
              child: Image.network(image,fit: BoxFit.cover,)),
        
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title,style: CustomTheme.theme.textTheme.headlineLarge,),
                  Text(additionalText!,style: CustomTheme.theme.textTheme.headlineMedium!.copyWith(
                    color: const Color.fromRGBO(193,193, 193, 1)),)
                ],
              ),
              IconButton(onPressed: (){}, icon: const Icon(Icons.arrow_right  ))
          ],
        ),
      ),
    );
  }
}
