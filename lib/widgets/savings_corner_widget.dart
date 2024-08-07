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
              Image.network('https://s3-alpha-sig.figma.com/img/1a88/ecbf/9c6ff8161befe376ff308aba8160f384?Expires=1724025600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=JFN8po90iOrTfsRANc1MVB50Smbbm1Zcalx5be-SUMvKr5rS6JPfCwpVBaDk0Sysbi-axfpnb-UvyANQF4KCqwyBxiIybOHj9MZT9A-dFpzxM5ydTnLAIopTGlMhDn5RR2U3SxqUFggz6t5jFYq3JHozwHIXV1EAIEg7Nxrw1-zjmYgK4K8OOZvFKXrYYxSyYEnv9eDLzotyA1Ea2PuTxYhCVxPpL0QpYsliPtgqNjPqZeuQTBdI5RUsxNJ1ZaKCIv3btot0gEVARCJRzfzPk5dAZGFO2KNWDljEXKHZDB29eo5i8pjjtQalybsPOyZl5Q6ZnXptDRUxCQlR8xLKIQ__',height:14.h ,width: 14.w,),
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