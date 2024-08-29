import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class SavingsCornerWidget extends StatelessWidget {
  const SavingsCornerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:52.h,
      width: 341.w,
      decoration: BoxDecoration(
        color:const Color.fromRGBO(20, 20, 20, 1),
        borderRadius: BorderRadius.all(Radius.circular(10.r))
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.network(height: 24.h,width:24.w ,'https://s3-alpha-sig.figma.com/img/1a88/ecbf/9c6ff8161befe376ff308aba8160f384?Expires=1725235200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=NWrZKfb9UcVo5Ufpy7gN7c1o~L588PfGJZf7vhK8BsQ94Hnd5LqTInQfUZQ7t1v10PwTRQxy5YPNIkO3rc8z7v~4bAE5n68Wuv8E~tpMVciNEq4o81BGlcxMLz3lwaY~uYhlVueqSQ3HVA~r9f41GEYa6KyEVtu-eedz9iGHs3zEYO8ZLCEmFSHEpdyyLNh1yEgJQxZ5ThH9Zj99LW~GEoQjM-cPHpUL0BndD0Lywd3AhGN8yz6tVG07SXlGD63e7YbNpelhg65g6vmsXSbT9soGdiHTu9j4MdlHfaLqcbIzssZBhnRgd9upBZAns9hNCWO14GKsiSqL5l8rt2J9VA__'),
              SizedBox(width: 10.w,),
              Text("View all coupons",style: CustomTheme.theme.textTheme.titleMedium,)
            ],

          ),
          IconButton(onPressed: (){}, icon: const Icon(Icons.arrow_right))
        ],
      ),
    );
  }
}