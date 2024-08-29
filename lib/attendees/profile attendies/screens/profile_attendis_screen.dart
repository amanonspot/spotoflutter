// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/profile%20attendies/model/user_model.dart';
import 'package:spoto/utils/theme.dart';

class ProfileAttendisScreen extends StatelessWidget {
    final UserModel userModel;
  const ProfileAttendisScreen({
    super.key,
    required this.userModel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: SizedBox(
          height: 30.h,
          width: 36.w,
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_left),
          ),
        ),
        actions: [
          SizedBox(
            height: 30.h,
            width: 36.w,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.favorite_border_rounded),
            ),
          ),
        ],
      ),
      body:  SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 124.h,
              width: 361.w,
              decoration:  BoxDecoration(
                color: const Color.fromRGBO(22, 22, 22, 1),
                border: Border(bottom: BorderSide(width: 1.5.w,color: const Color.fromRGBO(165, 122, 235, 1)))
              ),
              child:  Row(
                children: [
                  CircleAvatar(
                    backgroundColor: 
                    const Color.fromRGBO(147, 126, 229,0.2),
                    child: Text(userModel.name[0],style: CustomTheme.theme.textTheme.displayLarge!.copyWith(fontSize: 24.sp),),
                  ),
                  Column(
                    children: [
                      Text(userModel.name,style: CustomTheme.theme.textTheme.displayLarge!.copyWith(fontSize: 18.sp),),
                      Text(userModel.email,style: CustomTheme.theme.textTheme.titleMedium,),
                      Text(userModel.phoneNumber,style: CustomTheme.theme.textTheme.titleMedium,)
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
