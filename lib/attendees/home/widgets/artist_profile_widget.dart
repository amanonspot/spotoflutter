// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class ArtistProfileWidget extends StatelessWidget {
  final String  artistImage;
  final String  artistName ;
  const ArtistProfileWidget({
    super.key,
    required this.artistImage,
    required this.artistName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 74.h,
          width: 74.w,
          child: CircleAvatar(
            radius: 74.r,
            backgroundImage:NetworkImage(artistImage),
          ),
        ),
        SizedBox(height: 20.h,),
        Text(artistName,style: CustomTheme.theme.textTheme.labelMedium,)
      ],
    );
  }
}
