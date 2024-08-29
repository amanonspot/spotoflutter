import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:spoto/attendees/home/widgets/artist_profile_widget.dart';
import 'package:spoto/attendees/home/widgets/cards_widget.dart';
import 'package:spoto/widgets/event_card_widget.dart';
import 'package:spoto/widgets/organizers_card_widget.dart';
import 'package:spoto/widgets/top_event_card_widget.dart';

import '../../../utils/theme.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final PageController _pageController = PageController(initialPage: 1,viewportFraction: 0.75);
  final int _itemCount = 3;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  const Color.fromRGBO(6, 6, 6, 1),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SafeArea(
              child: Stack(
                children: [
                  Card(
                    elevation: 25,
                    margin: EdgeInsets.zero,
                    shadowColor: const Color(0xFFA67AEB).withOpacity(0.3),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40.r)),
                    child: Container(
                      height: 335.h,
                      decoration: BoxDecoration(
                          color: const Color(0xFFA67AEB),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(40.r),
                              bottomLeft: Radius.circular(40.r))),
                    ),
                  ),
                  Container(
                    height: 334.h,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              const Color(0xFF1D1528).withOpacity(1.0),
                              const Color(0xFF060606),
                              const Color(0xFF060606),
                              const Color(0xFF060606),
                              const Color(0xFF060606),
                              const Color(0xFF060606)
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter),
                        borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(40.r),
                            bottomLeft: Radius.circular(40.r))),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 26.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Bangalore',
                                      style: CustomTheme
                                          .theme.textTheme.displayLarge,
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(top: 4.0.h),
                                      child: SvgPicture.asset(
                                        'assets/auth/downwardarrow.svg',
                                        width: 12.w,
                                        height: 10.07.h,
                                      ),
                                    ),
                                  ],
                                ),
                                SvgPicture.asset(
                                  'assets/auth/profileicon.svg',
                                  width: 34.w,
                                  height: 34.h,
                                  fit: BoxFit.fitWidth,
                                ),
                              ],
                            ),
                          ),
                          TextField(
                            style: const TextStyle(color: Colors.black,fontSize: 15),
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              filled: true,
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 15.h),
                              hintText: 'Search events...',
                              hintStyle: CustomTheme.theme.textTheme.displayMedium
                                  ?.copyWith(color: const Color(0xFF161616)),
                              prefixIcon: SvgPicture.asset(
                                'assets/auth/searchicon.svg',
                                width: 18.02.w,
                                height: 18.02.h,
                                fit: BoxFit.scaleDown,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Colors.transparent),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 50.h,
                          ),
                          SvgPicture.asset(
                            'assets/auth/bookyourspotlogo.svg',
                            height: 14.h,
                            fit: BoxFit.fitWidth,
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/auth/spotologosvg.svg',
                                width: 255.w,
                                height: 68.h,
                                fit: BoxFit.fitWidth,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 35.h,
            ),
            Text(
              'What are you looking for?',
              style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
            ),
            SizedBox(height: 15.h,),
            Wrap(
               spacing: 8.0.w,
              
              runSpacing: 8.0.h, // Vertical spacing between cards
              children: const [
                BuildCard(title: 'Experiences'),
                BuildCard(title: 'Comedy Clubs'),
                BuildCard(title: 'Night Clubs'),
                BuildCard(title: 'MICE'),
                BuildCard(title: 'Concerts'),
              ],
            ),
            SizedBox(
              height: 35.h,
            ),
            Container(
              height: 93.h,
              width: 347.w,
              margin: EdgeInsets.symmetric(horizontal: 25.w),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(177, 240, 65, 1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                   Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 53.h,
                        width: 155.w,

                        child: Text(
                          'Connect and Earn with Spoto',
                          style:CustomTheme.theme.textTheme.displayLarge!.copyWith(color: Colors.black)
                        ),
                      ),
                      // Text(
                      //   'with Spoto',
                      //   style:CustomTheme.theme.textTheme.displaySmall!.copyWith(
                      //     color: Colors.black,
                      //     fontWeight: FontWeight.bold,
                      //     fontSize: 20.sp
                      //   )
                   
                      
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/auth/icons8-spotify-48.png',height: 34.h,width: 34.w,),
                      Text("Spotify",style: CustomTheme.theme.textTheme.labelLarge!.copyWith(color: Colors.black,fontWeight: FontWeight.bold,),)
                    ],
                  ),
                  Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/auth/icons8-apple-music-48.png',height: 34.h,width: 34.w,),
                      Text("Apple Music",style: CustomTheme.theme.textTheme.labelLarge!.copyWith(color: Colors.black,fontWeight: FontWeight.bold,),)
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: 35.h,
            ),
            Text(
              'Recommended Events',
              style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
            ),
            
            SizedBox(
              height: 35.h,
            ),
            SizedBox(
              height: 350.h, // Set a specific height for the ListView
              child: PageView.builder(
                controller: _pageController,
                itemCount: _itemCount,
                itemBuilder: (context, index) {
                  return AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double scale = 1.0;
                      if (_pageController.position.haveDimensions) {
                        scale = _pageController.page! - index;
                        scale = (1 - (scale.abs() * 0.3)).clamp(0.0, 1.0);
                      }
                      return Center(
                        child: SizedBox(
                          height: Curves.easeOut.transform(scale) * 350.h,
                          width: Curves.easeOut.transform(scale) * 266.w,
                          child: child,
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.w), // Adjust the spacing
                      child: const EventCardWidget(
                        eventName: 'Event Name',
                        eventDate: '24 June - 2024',
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20.h,),
            SmoothPageIndicator(
              controller: _pageController, // PageController
              count: _itemCount,
              effect: const SlideEffect(
                spacing:  8.0,    
                dotWidth:  8.0,    
                dotHeight:  8.0,    
                paintStyle:  PaintingStyle.stroke,    
                strokeWidth:  1.5,    
                dotColor:  Colors.grey,    
                activeDotColor:  Color.fromRGBO(170,235, 5, 1) 
              ),
            ),
              SizedBox(
              height: 35.h,
            ),
            Text(
              'Top Events',
              style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
            ),
            Container(
              height: 32.h,
              width: Size.infinite.width,
              margin: EdgeInsets.only(left: 26.w,top: 8.h),
              child: ListView.builder(itemCount: 3,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context,index)
              {
                  return GestureDetector(
                    child: Container(
                      alignment: Alignment.center,
                      height: 32.h,
                      width: 94.w,
                      margin: EdgeInsets.only(left: 16.w),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(22,22 ,22, 1),
                        borderRadius: BorderRadius.all(Radius.circular(10.r)),
                        border:Border(
                          bottom: BorderSide( color: const Color.fromRGBO(166, 122,235,1),
            width: 1.5.w,)
                        )
                      ),
                      child: const Center(child: Text("Comedy Clubs")),
                    ),
                  );
              }),
            ),
             
            SizedBox(
              height: 35.h,
            ),
            SizedBox(
              height: 404.h,
              child: const TopEventCardWidget(eventName: 'Electrific Event', eventDate:'12th August 2024'),
            ),
             SizedBox(
              height: 15.h,
            ),
            SizedBox(
              height: 404.h,
              child: const TopEventCardWidget(eventName: 'Electrific Event', eventDate:'12th August 2024'),
            ),
             SizedBox(
              height: 15.h,
            ),
            SizedBox(
              height: 404.h,
              child: const TopEventCardWidget(eventName: 'Electrific Event', eventDate:'12th August 2024'),
            ),
              SizedBox(
              height: 35.h,
            ),
            Text(
              'Top Artists in your city',
              style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
            ),
            
            SizedBox(
              height: 35.h,
            ),
            SizedBox(
              height: 200.h,
              child: ListView.builder(
                controller: PageController(initialPage: 5),
                itemCount: 10,scrollDirection: Axis.horizontal,itemBuilder: (context,index){
                return const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: ArtistProfileWidget(artistImage:'https://s3-alpha-sig.figma.com/img/fb23/f51e/dd51dfcd2f578f85cdc4676a9238784c?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=QVL1PBx0Tr5GnI7X7AmOJihx6-mYyh0jJ-X~4jm9nL08OBadMV7FEVr-9BV1dMUlyz72Im5ZskdB6L69lmXIMN3Ha8m5dI-qrER1x4muMsQEd-XOnVtGw~YowNWt9Jtc9ZqgrEWLu-kIt0b1pgi0~JDnQzjO0mpZyqK2qRvJlWXtNmCeb9V3gR9efw~5W0XYlZ0jaAUYDKB0zbS~yjwbC8wPCFrWpNM~6Zlx67GTplV4kdFqTIa~3xJIkNNZZ00G1FbM6V11b2IQ0ZdeD0m5sRG5-2peG3y8iyB3o9rRIlSyh-6ErDkpMQ9JwgujF0OrCzV94rwKNXh0wOa1nYyU-w__&width=1000', artistName: 'Manav' ,),
                ); 
              }),
            ),
      
              SizedBox(
              height: 1.h,
            ),
            Text(
              'Top Organizers',
              style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
            ),
            
            SizedBox(
              height: 5.h,
            ),
            Container(
              height: 190.h,
              margin: const EdgeInsets.all(10),
              child:ListView.builder(itemCount: 10,scrollDirection: Axis.horizontal,itemBuilder: (context,index){
                return  const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: OrganizersCardWidget(clubImage: '', clubName:'Test', followers: 550),
                );
              })
            ),
            SizedBox(height: 5.h,),
             Text(
              'Explore All Events',
              style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
            ),
            Container(
              height: 32.h,
              width: Size.infinite.width,
              margin: EdgeInsets.only(left: 26.w,top: 8.h),
              child: ListView.builder(itemCount: 5,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context,index)
              {
                  return GestureDetector(
                    child: Container(
                      alignment: Alignment.center,
                      height: 32.h,
                      width: 94.w,
                      margin: EdgeInsets.only(left: 16.w),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(22,22 ,22, 1),
                        borderRadius: BorderRadius.all(Radius.circular(10.r)),
                        border:Border(
                          bottom: BorderSide( color: const Color.fromRGBO(166, 122,235,1),
            width: 1.5.w,)
                        )
                      ),
                      child: const Center(child: Text("Comedy Clubs")),
                    ),
                  );
              }),
            ),
            SizedBox(
              height: 35.h,
            ),
            SizedBox(
              height: 404.h,
              child: const TopEventCardWidget(eventName: 'Electrific Event', eventDate:'12th August 2024'),
            ),
            SizedBox(
              height: 35.h,
            ),
            SizedBox(
              height: 404.h,
              child: const TopEventCardWidget(eventName: 'Electrific Event', eventDate:'12th August 2024'),
            ),
            SizedBox(
              height: 35.h,
            ),
            SizedBox(
              height: 404.h,
              child: const TopEventCardWidget(eventName: 'Electrific Event', eventDate:'12th August 2024'),
            ),
          ],
        ),
      ),
    );
  }
}
