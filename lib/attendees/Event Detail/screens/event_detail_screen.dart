import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/about_event_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/event_artist_card_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/event_date_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/event_name_detail_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/from_to_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/gallery_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/location_event_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/organised_by_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/price_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/show_flow_artist_widget.dart';
import 'package:spoto/attendees/Event%20Detail/widgets/ticket_card_widget.dart';
import 'package:spoto/attendees/tickets/screens/book_tickets_screen.dart';
import 'package:spoto/utils/theme.dart';

class EventDetailPage extends StatefulWidget {
  const EventDetailPage({super.key});

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(0.0),
              child: Container(
                height: 32.0,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32.0),
                    topRight: Radius.circular(32.0),
                  ),
                ),
              ),
            ),
            expandedHeight: 400.0,
            floating: false,
            stretch: true,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [
                StretchMode.blurBackground,
                StretchMode.zoomBackground,
              ],
              background: Image.asset(
                height: 480.h,
                width: 393.w,
                './assets/auth/temp_image.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const EventNameDetailWidget(
                                  eventName:
                                      'Jazz DJ and Hip-Hop Sessions and more - Banglore'),
                              Container(
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 0),
                                child: Text(
                                  "By ICLUBNYC and team",
                                  style: CustomTheme
                                      .theme.textTheme.labelMedium!
                                      .copyWith(color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const PriceWidget(price: '\$500'),
                      ],
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    const EventDateWidget(eventDate: '11th- June'),
                    SizedBox(
                      height: 15.h,
                    ),
                    const FromToWidget(to: '7:30 P.M', from: '10:30 P.M'),
                    SizedBox(
                      height: 15.h,
                    ),
                    const LocationEventWidget(
                        placeName: 'New Horizon College of Engineering',
                        address:
                            'Belandur, near outer ring road, Kadabeesanahalli, Bengaluru, KA 0221'),
                    SizedBox(
                      height: 30.h,
                    ),
                    Text("Artist",
                        style: CustomTheme.theme.textTheme.displayLarge!
                            .copyWith(color: Colors.black)),
                    SizedBox(
                      height: 15.h,
                    ),
                    const EventArtistCardWidget(
                      artistDesc:
                          'Join us for an electrifying night of beats and rhythms at our college DJ evening.',
                      artistImg:
                          './assets/auth/temp_image.png',
                      artistName: 'Tasmania, DJ',
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Text("Show flow",
                        style: CustomTheme.theme.textTheme.displayLarge!
                            .copyWith(color: Colors.black)),
                    SizedBox(
                      height: 15.h,
                    ),
                    TabBar(
                      controller: _tabController,
                      dividerColor: Colors.white,
                      tabs: const [
                        Tab(text: 'Day 1'),
                        Tab(text: 'Day 2'),
                        Tab(text: 'Day 3'),
                        Tab(text: 'Day 4'),
                        Tab(text: 'Day 5'),
                      ],
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    SizedBox(
                      height: 150, // Set a fixed height
                      child: TabBarView(
                        controller: _tabController,
                        children: const [
                          ShowFlowArtistWidget(
                              img:
                                  './assets/auth/temp_image.png',
                              name: 'Tasmania',
                              from: '5:30 P.M',
                              to: '10:00 P.M',
                              desc:
                                  'Join us for an electrifying night of beats and rhythms at our college DJ evening.'),
                          ShowFlowArtistWidget(
                              img:
                                  './assets/auth/temp_image.png',
                              name: 'Tasmania',
                              from: '5:30 P.M',
                              to: '10:00 P.M',
                              desc:
                                  'Join us for an electrifying night of beats and rhythms at our college DJ evening.'),
                          ShowFlowArtistWidget(
                              img : './assets/auth/temp_image.png',
                              name: 'Tasmania',
                              from: '5:30 P.M',
                              to: '10:00 P.M',
                              desc:
                                  'Join us for an electrifying night of beats and rhythms at our college DJ evening.'),
                          ShowFlowArtistWidget(
                              img:
                                 './assets/auth/temp_image.png',
                              name: 'Tasmania',
                              from: '5:30 P.M',
                              to: '10:00 P.M',
                              desc:
                                  'Join us for an electrifying night of beats and rhythms at our college DJ evening.'),
                          ShowFlowArtistWidget(
                              img:
                                  './assets/auth/temp_image.png',
                              name: 'Tasmania',
                              from: '5:30 P.M',
                              to: '10:00 P.M',
                              desc:
                                  'Join us for an electrifying night of beats and rhythms at our college DJ evening.')
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 0.h,
                    ),
                    Text("About",
                        style: CustomTheme.theme.textTheme.displayLarge!
                            .copyWith(color: Colors.black)),
                    SizedBox(
                      height: 15.h,
                    ),
                    const AboutEventWidget(
                        about:
                            'Join us for an electrifying night of beats and rhythms at our college\'s DJ extravaganza featuring the sensational Tasmina! Get ready to dance the night away as Tasmina takes the stage, spinning the latest tracks and classic favorites. Whether you\'re a seasoned party-goer or just looking for a night of fun, this event promises to be one you won\'t want to miss. So grab your friends and come join us for an unforgettable evening.'),
                    Text("Gallery",
                        style: CustomTheme.theme.textTheme.displayLarge!
                            .copyWith(color: Colors.black)),
                    SizedBox(
                      height: 170.h,
                      child: ListView.builder(
                          itemCount: 5,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: GalleryWidget(
                                  img:
                                      './assets/auth/temp_image.png'),
                            );
                          }),
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    const Center(
                        child: OrganizerByCardWidget(
                            clubImage:
                                './assets/auth/temp_image.png',
                            clubName: 'Test',
                            followers: 550)),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32.r),
                      topRight: Radius.circular(32.r))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40.h),
                  Center(
                      child: Text(
                    'Tickets and Inclusions',
                    style: CustomTheme.theme.textTheme.displayLarge,
                  )),
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                      margin: EdgeInsets.only(left: 25.w),
                      child: Text(
                        'Phase 1 Ends soon',
                        style: CustomTheme.theme.textTheme.titleMedium,
                      )),
                  const TicketCardWidget(progress: 92),
                  SizedBox(
                    height: 5.h,
                  ),
                  const TicketCardWidget(progress: 12),
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                      margin: EdgeInsets.only(left: 25.w),
                      child: Text(
                        'Phase ll',
                        style: CustomTheme.theme.textTheme.titleMedium,
                      )),
                  const TicketCardWidget(progress: 52),
                  SizedBox(
                    height: 5.h,
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  const TicketCardWidget(progress: 52),
                  SizedBox(
                    height: 10.h,
                  ),
                  Center(
                      child: ElevatedButton(
                          style: ButtonStyle(
                              minimumSize:
                                  WidgetStateProperty.all(Size(341.w, 50.h))),
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return const BookTicketsScreen();
                            }));
                          },
                          child: const Text("Book Now"))),
                  SizedBox(
                    height: 80.h,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
