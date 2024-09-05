import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/voucher/widgets/voucher_widget.dart';
import 'package:spoto/utils/theme.dart';

class VoucherScreen extends StatefulWidget {
  const VoucherScreen({super.key});

  @override
  State<VoucherScreen> createState() => _VoucherScreenState();
}

class _VoucherScreenState extends State<VoucherScreen> with SingleTickerProviderStateMixin{
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Rewards",
          style: CustomTheme.theme.textTheme.displayMedium!
              .copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            height: 116.h,
            width: 341.w,
            decoration: BoxDecoration(
                border: Border.all(color: const Color.fromRGBO(0, 0, 0, .1)),
                color: const Color.fromRGBO(255, 255, 255, 0.06)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  child: Column(
                    children: [
                      Text(
                        "Coin rewards",
                        style: CustomTheme.theme.textTheme.titleMedium,
                      ),
                      Row(
                        children: [
                          Text(
                            "0",
                            style: CustomTheme.theme.textTheme.displayLarge!
                                .copyWith(fontSize: 20.sp),
                          ),
                          // Image.asset(
                          //   './assets/attendies/coins.png',
                          //   height: 18.h,
                          //   width: 18.w,
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
                VerticalDivider(
                  width: 44.w,
                ),
                Container(
                  child: Column(
                    children: [
                      Text(
                        "Vouchers",
                        style: CustomTheme.theme.textTheme.titleMedium,
                      ),
                      Text(
                        "0",
                        style: CustomTheme.theme.textTheme.displayLarge!
                            .copyWith(fontSize: 20.sp),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
                      text: 'All',
                    ),
                    Tab(
                      text: 'Expiring Soon',
                    ),
                    Tab(
                      text: 'Expired',
                    ),
                  ],
                ),
              ),
              SizedBox(width: 80.w),
               // This will push the tabs to the left.
            ],
          ),
          
        ),
        TabBarView(controller: _tabController,children: const [
         VoucherWidget(),
         VoucherWidget(),
         VoucherWidget()
        ])
        ],
      ),
    );
  }
}
