import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class AllTicketsScreen extends StatefulWidget {
  const AllTicketsScreen({super.key});

  @override
  State<AllTicketsScreen> createState() => _AllTicketsScreenState();
}

class _AllTicketsScreenState extends State<AllTicketsScreen> with  SingleTickerProviderStateMixin {
  late  TabController _tabController ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController= TabController(length: 3, vsync: this);
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _tabController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 30.h,
                width: 36.w,
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(255, 255, 255 , 0.16)
                ),
                child: Icon(Icons.arrow_back,color: Colors.white,size: 10.h,),
              ),
              Container(
                height: 30.h,
                width: 36.w,
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(255, 255, 255 , 0.16)
                ),
                child: Icon(Icons.person,color: Colors.white,size: 10.h,),
              )
            ],
          )
        ],
      ),
      body: Column(
        children: [
          TabBar(
            indicatorColor: const Color.fromRGBO(166, 122, 235, 1),
            unselectedLabelColor: const Color.fromRGBO(142, 142, 142,1),
            unselectedLabelStyle: CustomTheme.theme.textTheme.titleMedium,
            labelColor: Colors.white,
            labelStyle: CustomTheme.theme.textTheme.titleMedium,
            controller:_tabController ,tabs: const [
            Tab(
              text: 'Upcoming',
            ),
            Tab(
              text: 'Past',
            ),
            Tab(
              text: 'Cancelled',
            )
          ]),
          TabBarView(controller: _tabController,
          children: const [

          ])
        ],
      ),
    );
  }
}