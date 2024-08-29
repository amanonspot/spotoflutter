import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/tickets/screens/book_tickets_screen.dart';
import 'package:spoto/utils/theme.dart';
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
              background: Image.network(
                height: 480.h,
                width: 393.w,
                'https://s3-alpha-sig.figma.com/img/a444/96fa/78dda621631d0292fdb30bbd6fec3190?Expires=1725235200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=cNYFEmjtwwXbrYnsbD6SCAdTIbguESF6CxPqm~~rNs623rHdfjxOdiG4VwBk~aASxd7rQmSckLI-i-EB6w50o3gSCgXE225cJEY0EWKK6kciPdWHfcfOpHxmBB9rzrATZKY3r9e-PkSjEiHiYgRc6yNjtjHKImfqv4kNpFGpkN~wVeJGu2rrT8Ff4nws15LiTb8MAwBfj6Y4cAOxTGd5VhcUvZOy99n0Mj49T6QuhJnpX9LygCYngwAz0UenkrXyQ-G0x~ZQpB2vgNYxCjWylFZcYlx58TRHKbxGCff7xfpnnFhHXV~mzOi5jEsYQ9Ynke~mPrjpQBb79O~ykk6ANg__',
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
                          'https://s3-alpha-sig.figma.com/img/7977/6579/da26265f1e9101307de35e2cc0e3fd5a?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=jfLn4RJE5dEOqVcZwYkPJRb8SNkZ8hg0jCp0Y26HLOWhOC3OYCzU1f-V9IyGgu-qDi52pgil3LA6LZQS0EL6~-T4cDMrIG~hccdjIS5RG6bGhJw3n6gi8VNTkw-jQdnq0YSq97i99~CSAWB1X4K4esLJS-uDIrLzYHPHSjmlbTLIN0wP-EgC4GB6NfCtMxxE9jRcKDhZLHfgKLeNX8gGr89L3ai74DL-2noS-Ca4m3Jmr9RpLs-DHZIYh6NYohirhJh896e8bhD8k9gagw0I-6bHVxQ~M2Ov29NwnhAqjLA0sa4mUTg5mY1i1P-eNCv15W4HnPvtU1~8HtNhW-xgtg__',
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
                                  'https://s3-alpha-sig.figma.com/img/7977/6579/da26265f1e9101307de35e2cc0e3fd5a?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=jfLn4RJE5dEOqVcZwYkPJRb8SNkZ8hg0jCp0Y26HLOWhOC3OYCzU1f-V9IyGgu-qDi52pgil3LA6LZQS0EL6~-T4cDMrIG~hccdjIS5RG6bGhJw3n6gi8VNTkw-jQdnq0YSq97i99~CSAWB1X4K4esLJS-uDIrLzYHPHSjmlbTLIN0wP-EgC4GB6NfCtMxxE9jRcKDhZLHfgKLeNX8gGr89L3ai74DL-2noS-Ca4m3Jmr9RpLs-DHZIYh6NYohirhJh896e8bhD8k9gagw0I-6bHVxQ~M2Ov29NwnhAqjLA0sa4mUTg5mY1i1P-eNCv15W4HnPvtU1~8HtNhW-xgtg__',
                              name: 'Tasmania',
                              from: '5:30 P.M',
                              to: '10:00 P.M',
                              desc:
                                  'Join us for an electrifying night of beats and rhythms at our college DJ evening.'),
                          ShowFlowArtistWidget(
                              img:
                                  'https://s3-alpha-sig.figma.com/img/7977/6579/da26265f1e9101307de35e2cc0e3fd5a?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=jfLn4RJE5dEOqVcZwYkPJRb8SNkZ8hg0jCp0Y26HLOWhOC3OYCzU1f-V9IyGgu-qDi52pgil3LA6LZQS0EL6~-T4cDMrIG~hccdjIS5RG6bGhJw3n6gi8VNTkw-jQdnq0YSq97i99~CSAWB1X4K4esLJS-uDIrLzYHPHSjmlbTLIN0wP-EgC4GB6NfCtMxxE9jRcKDhZLHfgKLeNX8gGr89L3ai74DL-2noS-Ca4m3Jmr9RpLs-DHZIYh6NYohirhJh896e8bhD8k9gagw0I-6bHVxQ~M2Ov29NwnhAqjLA0sa4mUTg5mY1i1P-eNCv15W4HnPvtU1~8HtNhW-xgtg__',
                              name: 'Tasmania',
                              from: '5:30 P.M',
                              to: '10:00 P.M',
                              desc:
                                  'Join us for an electrifying night of beats and rhythms at our college DJ evening.'),
                          ShowFlowArtistWidget(
                              img:
                                  'https://s3-alpha-sig.figma.com/img/7977/6579/da26265f1e9101307de35e2cc0e3fd5a?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=jfLn4RJE5dEOqVcZwYkPJRb8SNkZ8hg0jCp0Y26HLOWhOC3OYCzU1f-V9IyGgu-qDi52pgil3LA6LZQS0EL6~-T4cDMrIG~hccdjIS5RG6bGhJw3n6gi8VNTkw-jQdnq0YSq97i99~CSAWB1X4K4esLJS-uDIrLzYHPHSjmlbTLIN0wP-EgC4GB6NfCtMxxE9jRcKDhZLHfgKLeNX8gGr89L3ai74DL-2noS-Ca4m3Jmr9RpLs-DHZIYh6NYohirhJh896e8bhD8k9gagw0I-6bHVxQ~M2Ov29NwnhAqjLA0sa4mUTg5mY1i1P-eNCv15W4HnPvtU1~8HtNhW-xgtg__',
                              name: 'Tasmania',
                              from: '5:30 P.M',
                              to: '10:00 P.M',
                              desc:
                                  'Join us for an electrifying night of beats and rhythms at our college DJ evening.'),
                          ShowFlowArtistWidget(
                              img:
                                  'https://s3-alpha-sig.figma.com/img/7977/6579/da26265f1e9101307de35e2cc0e3fd5a?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=jfLn4RJE5dEOqVcZwYkPJRb8SNkZ8hg0jCp0Y26HLOWhOC3OYCzU1f-V9IyGgu-qDi52pgil3LA6LZQS0EL6~-T4cDMrIG~hccdjIS5RG6bGhJw3n6gi8VNTkw-jQdnq0YSq97i99~CSAWB1X4K4esLJS-uDIrLzYHPHSjmlbTLIN0wP-EgC4GB6NfCtMxxE9jRcKDhZLHfgKLeNX8gGr89L3ai74DL-2noS-Ca4m3Jmr9RpLs-DHZIYh6NYohirhJh896e8bhD8k9gagw0I-6bHVxQ~M2Ov29NwnhAqjLA0sa4mUTg5mY1i1P-eNCv15W4HnPvtU1~8HtNhW-xgtg__',
                              name: 'Tasmania',
                              from: '5:30 P.M',
                              to: '10:00 P.M',
                              desc:
                                  'Join us for an electrifying night of beats and rhythms at our college DJ evening.'),
                          ShowFlowArtistWidget(
                              img:
                                  'https://s3-alpha-sig.figma.com/img/7977/6579/da26265f1e9101307de35e2cc0e3fd5a?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=jfLn4RJE5dEOqVcZwYkPJRb8SNkZ8hg0jCp0Y26HLOWhOC3OYCzU1f-V9IyGgu-qDi52pgil3LA6LZQS0EL6~-T4cDMrIG~hccdjIS5RG6bGhJw3n6gi8VNTkw-jQdnq0YSq97i99~CSAWB1X4K4esLJS-uDIrLzYHPHSjmlbTLIN0wP-EgC4GB6NfCtMxxE9jRcKDhZLHfgKLeNX8gGr89L3ai74DL-2noS-Ca4m3Jmr9RpLs-DHZIYh6NYohirhJh896e8bhD8k9gagw0I-6bHVxQ~M2Ov29NwnhAqjLA0sa4mUTg5mY1i1P-eNCv15W4HnPvtU1~8HtNhW-xgtg__',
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
                                      'https://s3-alpha-sig.figma.com/img/2b9f/f880/76d3c849e2da0ab879504c13c2069273?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=Sl149-OILrs1Zg~1iek-aB76h~db88KP-PqdMnt45fCzgnUThwyVxr1Aa0n4-OkW5bYS0fa0zzkoeKFU~EgeZ-o7JTqiEjeFYY5eUGj~G1iHfZDC8~lsrJmGgsjHusAuJcxpLb7rB8dsjwPTaGUUMVFY4dxPL6NwATix4~SG7lJ7jYZQNR5uQq~8vJ9oEFAR9J8hNn~5OVAZAucK5tKUZRRs9VpjrUdhOPJFLP4gSAKFwjWLHtPgp4Ov4z7TxNDU8JQVH8yDber8qm2bC2Zl8GYrRvely5DFm0vbfNCCWnusJ8mdtIqbRnozW8WaSn0Ub9Yqi7He6XC2DQalOtzsUA__'),
                            );
                          }),
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    const Center(
                        child: OrganizerByCardWidget(
                            clubImage:
                                'https://s3-alpha-sig.figma.com/img/d0e9/da8b/c5555d6c6b9a8275190501a43012c85c?Expires=1723420800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=JMM53jJUHTzji4FDHQdAuEaHNkIwW5feklJqBYK4j-6bK5ass5D6efdy5JCCiUN-pyRAjW~kcx8np6Fm5wTiP0oBDtkrphZnwgOzW4BvVDdxXb44XRaDJELnmR49GGAns8HvkGGTFEa6caX62GcMvISFTNWVS07BrS3IwuwRIc6tP47LOrgLTxwouN4lXgFuxbM4zjvxK-RShBq-aj~EeDRZ-7T0sZOnIyyqal29EcWChvw2n7TkE7aVgb3nWCEwxyovzvxG2SdvpzFxo47YNp1vMpZEvLpW-j6O0gPBVp9eQ5h5hUhJdTkksKFDYXhYqxb5rQn-wylZm2VuFVFMvQ__',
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
                                  MaterialStateProperty.all(Size(341.w, 50.h))),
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
