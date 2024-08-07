import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';
class YourDetailsWidget extends StatelessWidget {
  const YourDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62.h,
      width: 341.w,
      decoration: BoxDecoration(
        color:  const Color.fromRGBO(20, 20, 20, 1),
        borderRadius: BorderRadius.all(Radius.circular(10.r))
      ),
      child: 
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 2.0),
                child: Text("Your Details",style: CustomTheme.theme.textTheme.titleMedium,),
              ),
              Padding(
                padding:const EdgeInsets.symmetric(horizontal: 8.0,vertical: 2.0),
                child: Text("Prathap Nair, 985232412",style: CustomTheme.theme.textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w300,color: const Color.fromRGBO(184
                , 184, 184, 1)),),
              )
            ],
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text("edit",style: CustomTheme.theme.textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w300,color: const Color.fromRGBO(250
                , 35, 59, 1))),
        )
        ],
      ),
    );
  }
}