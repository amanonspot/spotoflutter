  // ignore_for_file: public_member_api_docs, sort_constructors_first
  import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

  class TextInputFormWidget extends StatelessWidget {
    final String title;
    final String hintText;
    const TextInputFormWidget({
      super.key,
      required this.title,
      required this.hintText,
    });

    @override
    Widget build(BuildContext context) {
      return  Container(
        child: Column(
          children: [
            Text(title,style: CustomTheme.theme.textTheme.headlineMedium,),
            Container(
              height: 56.h,
              width: 345.w,
              decoration:  BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
                color: const Color.fromRGBO( 55, 55, 55, 1),
              ),
              child: TextFormField(
                
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: hintText
                ),
              ),
            )
          ],
        ),
      );
    }
  }
