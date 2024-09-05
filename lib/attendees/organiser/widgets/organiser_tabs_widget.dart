import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/widgets/past_event_widget.dart';
import 'package:spoto/widgets/top_event_card_widget.dart';

class OrganiserTabsWidget extends StatefulWidget {
  const OrganiserTabsWidget({super.key});

  @override
  State<OrganiserTabsWidget> createState() => _OrganiserTabsWidgetState();
}

class _OrganiserTabsWidgetState extends State<OrganiserTabsWidget>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 68.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Flexible(
                child: TabBar(
                  padding: EdgeInsets.zero,
                  dividerColor: Colors.transparent,
                  controller: _tabController,
                  tabs: const [
                    Tab(
                      text: 'Events',
                    ),
                    Tab(
                      text: 'Collections',
                    ),
                    Tab(
                      text: 'About',
                    ),
                  ],
                ),
              ),
              SizedBox(width: 80.w), // This will push the tabs to the left.
            ],
          ),
        ),

         Padding(
           padding: EdgeInsets.symmetric(horizontal: 25.w,vertical: 10.h),
           child: Text("Upcoming",style: CustomTheme.theme.textTheme.displayLarge,),
         ),
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
          child: SizedBox(
            height: 404.h,
            child: const TopEventCardWidget(
              eventName: 'Electrific Event',
              eventDate: '12th August 2024',
            ),
          ),
        ),
        Padding(
        padding:  EdgeInsets.symmetric(horizontal: 25.w),
          child: Text("Past Events",style: CustomTheme.theme.textTheme.displayLarge,),
        ),
         Padding(
           padding:EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
           child: SizedBox(
            height: 404.h,
            child: const PastEventCardWidget(
              eventName: 'Electrific Event',
              eventDate: '12th August 2024',
            ),
                   ),
         ),
         SizedBox(height: 40.h,),
      ],
    );
  }
}
