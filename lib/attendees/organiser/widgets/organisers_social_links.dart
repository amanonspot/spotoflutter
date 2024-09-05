// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class OrganisersSocialLinks extends StatelessWidget {
  final List<String> socialLinks;
  const OrganisersSocialLinks({
    super.key,
    required this.socialLinks,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 80.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Follow me',style: CustomTheme.theme.textTheme.titleLarge,),
          for(var image in socialLinks)
            Image.asset(image,height:32.h ,width:32.w ,)    
        ],
      ),
    );
  }
}
