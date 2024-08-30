// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class ConnectedAccountsWidget extends StatelessWidget {
  final  bool   first ;
 final   bool    last;
 final String image;
 final String name;
  const ConnectedAccountsWidget({
    super.key,
    required this.first,
    required this.last,
    required this.image,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.h,
      width: 361.w,
      decoration:  BoxDecoration(
        color: const Color.fromRGBO(22, 22, 22, 1),
         borderRadius: BorderRadius.vertical(top: first ==true ?  Radius.circular(10.r) :Radius.circular(0.r) 
        ,
        bottom: last ==true ?  Radius.circular(10.r) :Radius.circular(0.r)) 
      ),
      child:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.asset(image,height: 26.h,width: 26.w,),
                SizedBox(width: 10.w,),
                Text(name,style: CustomTheme.theme.textTheme.titleMedium,)
              ],
            ),
            Container(
                                height: 24.h,
                                width: 24.w,
                                decoration: BoxDecoration(
                                  color: const Color.fromRGBO(255, 255, 255, 0.16),
                                  borderRadius: BorderRadius.circular(15
                                      .r), // Simplified to use circular for all corners
                                ),
                                child: Center(
                                  // Center the IconButton inside the container
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.add, // Rupee icon
                                      color: Colors.white,
                                      size: 12.sp,
                                    ),
                                  ),
                                ),
                              ),
          ],
        ),
      ),
    );
  }
}
