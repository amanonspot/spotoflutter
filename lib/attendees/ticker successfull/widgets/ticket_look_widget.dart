import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/widgets/coupons_widget.dart';

class TicketLookWidget extends StatelessWidget {
  const TicketLookWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 789.h,
      width: 341.w,
      margin: EdgeInsets.symmetric(horizontal: 26.w,),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(22, 22, 22, 1),
        border: Border(
          bottom: BorderSide(
            color: const Color.fromRGBO(166, 122, 235, 1),
            width: 1.5.w,
          )
        )
      ),
      child: Stack(
        children: [
          CustomPaint(
            painter: SideCutCustomPaint(),
            child: SizedBox(
              height: 789.h,
              width: 341.w,
              child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(
                      child: Column(
                        children: [
                          Text(
                            "Scan the QR code at the ticket counter to enter",
                            style: CustomTheme.theme.textTheme.titleMedium),
                          Text(
                            "Please carry a valid ID proof with you",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w300, fontSize: 12.sp),
                          ),
                          SizedBox(height: 30.h),
                          
                          Text(
                            "Ticket ID",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w300, fontSize: 12.sp),
                          ),
                          SizedBox(
                            height: 142.h,
                            width: 171.w,
                            child: Center(
                              child: Image.network('https://s3-alpha-sig.figma.com/img/091f/5752/394c6d43195d598e841f31214efc7d4a?Expires=1725235200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=NW3EbLrwe1lGdpiK5AHXQwjLMY3KpYYKU4QNXAdIClbR1Q0tq8IgL52E2MyIitOoB2YfT9ulk6Ni0uTxINtHUWHm5P7x~VhQx61MqjtZLkxy~HiXk1rg310PrOAtzDxcjSPEMTSDnhExdi9CdoXJ8F3MgwgRuRzVp4WCrcoukDf1F0tynoKFUgFapkSLKCfy94RaeHz5jhuQoy1YCkUwC63c9vSdFoZsO1vYlVXDZjtZgZvy2Gvkx1gmvdY4ifnuJuP23fdCEKbLHhO~5SVhbQ6nPtMWtJ3UMXJQB0L0OyRTkKFGgIbFeP4WfFb-vYMUaJClVhPjz8JOGROb-hJWow__'),
                            ),
                          ),
                          Text(
                            "SMKFTEWP",
                            style:CustomTheme.theme.textTheme.displayLarge,
                          ),
                          Text(
                            "RSVP x 1",
                            style: TextStyle(color: Colors.white, fontSize: 16.sp),
                          ),
                          const Divider(color: Colors.grey),
                          ListTile(
                           leading: Container(
                              height: 30.h,
                              width: 32.w,
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(255, 255, 255, 0.06),
                                borderRadius: BorderRadius.all(Radius.circular(6.r)),
                                border: Border.all(color: const Color.fromRGBO(255, 255, 255, 0.1),width: 1.w)
                              ),
                              child: const Icon(Icons.airplane_ticket, color: Colors.white,size: 12,)),
                            title: Text('Ticket type', style: CustomTheme.theme.textTheme.titleMedium),
                            subtitle: Text('RSVP (1)', style: TextStyle(color: Colors.white,fontSize: 10.sp,fontWeight: FontWeight.w400)),
                          ),
                          ListTile(
                            leading: Container(
                              height: 30.h,
                              width: 32.w,
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(255, 255, 255, 0.06),
                                borderRadius: BorderRadius.all(Radius.circular(6.r)),
                                border: Border.all(color: const Color.fromRGBO(255, 255, 255, 0.1),width: 1.w)
                              ),
                              child: const Icon(Icons.location_on, color: Colors.white,size: 12,)),
                            title: Text('Sunday, May 20, 2024', style: CustomTheme.theme.textTheme.titleMedium),
                            subtitle: Text('01:00 PM - 11:00 PM IST', style: TextStyle(color: Colors.white,fontSize: 10.sp,fontWeight: FontWeight.w400)),
                          ),
                          ListTile(
                           leading: Container(
                              height: 30.h,
                              width: 32.w,
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(255, 255, 255, 0.06),
                                borderRadius: BorderRadius.all(Radius.circular(6.r)),
                                border: Border.all(color: const Color.fromRGBO(255, 255, 255, 0.1),width: 1.w)
                              ),
                              child: const Icon(Icons.calendar_today, color: Colors.white,size: 12,)),
                            title: Text('Sunny Tunes', style: CustomTheme.theme.textTheme.titleMedium),
                            subtitle: Text('Hard Rock Cafe', style: TextStyle(color: Colors.white,fontSize: 10.sp,fontWeight: FontWeight.w400)),
                            
                          ),
                          const Spacer(),

                          const CouponsWidget(),
                          SizedBox(
                          height: 40.h,)
                          
                        ],
                      ),
                    ),
                  ),
            ),
          )
        ],
      ),
    );
  }
}

class SideCutCustomPaint  extends CustomPainter{
  @override
  void paint(Canvas canvas, Size size) {
    
    var h = size.height;
    var w = size.width;

    canvas.drawArc(Rect.fromCircle(center: Offset(0, h/2), radius: 30.r), 0,10, false,Paint()..style=PaintingStyle.fill..color=Colors.black);

    canvas.drawArc(Rect.fromCircle(center: Offset(w, h/2), radius: 30.r), 0,10, false,Paint()..style=PaintingStyle.fill..color=Colors.black);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    
    return false;
  }
}