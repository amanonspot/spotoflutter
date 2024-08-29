// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/detaills%20for%20you/screens/details_for_you_screen.dart';
import 'package:spoto/attendees/organiser/model/organiser_model.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/attendees/organiser/widgets/organiser_profile_widget.dart';
import 'package:spoto/attendees/organiser/widgets/organiser_tabs_widget.dart';
import 'package:spoto/attendees/organiser/widgets/organisers_social_links.dart';

class OrganiserPage extends StatefulWidget {
  final OrganiserModel organiserModel;
  const OrganiserPage({
    super.key,
    required this.organiserModel,
  });

  @override
  State<OrganiserPage> createState() => _OrganiserPageState();
}

class _OrganiserPageState extends State<OrganiserPage>{
  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading:  Container(
                height: 30.h,
                width: 36.w,
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(255, 255, 255 , 0.16)
                ),
                child: Icon(Icons.arrow_back,color: Colors.white,size: 20.h,),
              ),
        actions:[
        
              Container(
                height: 30.h,
                width: 36.w,
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(255, 255, 255 , 0.16)
                ),
                child: Icon(Icons.person,color: Colors.white,size: 20.h,),
              )
            ]
          
        
      ),
      body:
               SingleChildScrollView(
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.center,
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 58.r,
                      backgroundImage: NetworkImage(widget.organiserModel.image),
                    ),
                    SizedBox(height: 10.h), // Added spacing between avatar and name
                    Text(
                      widget.organiserModel.name,
                      style: CustomTheme.theme.textTheme.displayLarge,
                    ),
                    SizedBox(height: 10.h,),
                    OrganiserProfileWidget(
                      events: widget.organiserModel.events,
                      nums: widget.organiserModel.followers,
                      rating: widget.organiserModel.ratings,
                    ),
                    SizedBox(height: 10.h,),
                    OrganisersSocialLinks(socialLinks: widget.organiserModel.socialLinks),
                    SizedBox(height: 10.h,),
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 20.w),
                    child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 50.h,
                              width: 165.w,
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(166, 122, 235, 1),
                                borderRadius: BorderRadius.all(Radius.circular(10.r)),
                              ),
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context){
                                    return const DetailsForYouScreen();
                                  }));
                                },
                                style: ButtonStyle(
                                  backgroundColor: WidgetStateProperty.all(
                                    const Color.fromRGBO(166, 122, 235, 1),
                                  ),
                                ),
                                child: Text(
                                  "Follow",
                                  style: CustomTheme.theme.textTheme.displayLarge,
                                ),
                              ),
                            ),
                            Container(
                              height: 50.h,
                              width: 165.w,
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                border: Border.all(
                                  color: const Color.fromRGBO(166, 122, 235, 1),
                                  width: 1.w,
                                ),
                                borderRadius: BorderRadius.all(Radius.circular(10.r)),
                              ),
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ButtonStyle(
                                  backgroundColor: WidgetStateProperty.all(
                                    Colors.transparent,
                                  ),
                                ),
                                child: Text(
                                  "Contact",
                                  style: CustomTheme.theme.textTheme.displayLarge,
                                ),
                              ),
                            ),
                          ],
                        ),
                  ),
                    
                   const OrganiserTabsWidget()
                  ],
                ),
              ),
            );     
        
      
    
  }
}
