// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/profile%20attendies/model/user_model.dart';
import 'package:spoto/attendees/profile%20attendies/widgets/account_widget.dart';
import 'package:spoto/attendees/profile%20attendies/widgets/connected_accounts_widget.dart';
import 'package:spoto/attendees/profile%20attendies/widgets/events_and_notifications_widget.dart';
import 'package:spoto/attendees/profile%20attendies/widgets/payment_methods_widget.dart';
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
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.only(left: 15.w,right: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            
                Container(
                  height: 124.h,
                  width: 361.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10.r)),
                      color: const Color.fromRGBO(22, 22, 22, 1),
                      border: Border(
                          bottom: BorderSide(
                              width: 1.5.w,
                              color: const Color.fromRGBO(165, 122, 235, 1)))),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: 25.w,
                        ),
                        child: SizedBox(
                          height: 54.h,
                          width: 54.w,
                          child: CircleAvatar(
                            radius: 54.r,
                            backgroundColor:
                                const Color.fromRGBO(147, 126, 229, 0.2),
                            child: Text(
                              userModel.name[0],
                              style: CustomTheme.theme.textTheme.displayLarge!
                                  .copyWith(fontSize: 24.sp),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 20.w,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 40.h,
                          ),
                          Text(
                            userModel.name,
                            style: CustomTheme.theme.textTheme.displayLarge!
                                .copyWith(fontSize: 18.sp),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          Text(
                            userModel.email,
                            style: CustomTheme.theme.textTheme.titleMedium,
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Text(
                            userModel.phoneNumber,
                            style: CustomTheme.theme.textTheme.titleMedium,
                          )
                        ],
                      )
                    ],
                
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 
                    Container(
                      height: 87.h,
                      width: 170.w,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10.r)),
                          color: const Color.fromRGBO(22, 22, 22, 1)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 30.h,
                              width: 30.w,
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
                                    Icons.money, // Rupee icon
                                    color: Colors.white,
                                    size: 14.sp,
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Earn with Spoto',
                                  style:
                                      CustomTheme.theme.textTheme.headlineSmall,
                                ),
                                Container(
                                  height: 17.h,
                                  width: 21.w,
                                  decoration: BoxDecoration(
                                      color:
                                          const Color.fromRGBO(232, 251, 198, 1),
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(4.r))),
                                  child: Center(
                                      child: Text(
                                    "0",
                                    style: CustomTheme.theme.textTheme.labelSmall!
                                        .copyWith(
                                            color: const Color.fromRGBO(
                                                250, 35, 59, 1),
                                            fontWeight: FontWeight.w400),
                                  )),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    
                  ),
                
                   Container(
                      height: 87.h,
                      width: 170.w,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10.r)),
                          color: const Color.fromRGBO(22, 22, 22, 1)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 30.h,
                              width: 30.w,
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
                                    Icons.favorite_border_outlined, // Rupee icon
                                    color: Colors.white,
                                    size: 14.sp,
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              'Favourites',
                              style: CustomTheme.theme.textTheme.headlineSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
               Text('Connected Accounts',style: CustomTheme.theme.textTheme.titleLarge,),
               SizedBox(
                height: 10.h,
              ),
               const ConnectedAccountsWidget(first: true, last:false, image: './assets/auth/icons8-spotify-48.png', name: 'Spotify'),
                const ConnectedAccountsWidget(first: false, last:true, image: './assets/auth/icons8-apple-music-48.png', name: 'Apple Music'),
                Container(
                  margin: EdgeInsets.only(left: 170.w),
                  child: Text('Just connect and earn credits!',style: CustomTheme.theme.textTheme.titleMedium!.copyWith(
                    color: const Color.fromRGBO(166, 122, 235, 1)
                  ),),
                ),
                 SizedBox(
                height: 10.h,
              ),
                  Text('Payment Methods',style: CustomTheme.theme.textTheme.titleLarge,),
                   SizedBox(
                height: 10.h,
              ),
                  const PaymentMethodsWidget(),
                   SizedBox(
                height: 10.h,
              ),
                  Text('Events and Notifications',style: CustomTheme.theme.textTheme.titleLarge,),
                   SizedBox(
                height: 10.h,
              ),
                  const EventsAndNotificationsWidget(),
                   SizedBox(
                height: 10.h,
              ),
                  Text('Account',style: CustomTheme.theme.textTheme.titleLarge,),
                   SizedBox(
                height: 10.h,
              ),
                  const AccountWidget(),
                SizedBox(height: 80.h,)
            ],
          ),
        ),
      ),
    );
  }
}
