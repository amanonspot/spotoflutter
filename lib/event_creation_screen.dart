import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/widgets/text_input_form_widget.dart';

class EventCreationScreen extends StatelessWidget {
  const EventCreationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double progress1 = 0.5;
    double progress2 = 0 ;
    double progress3 = 0;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: SizedBox(
          height: 30.h,
          width: 36.w,
          child: IconButton(onPressed: (){}, icon: const Icon(Icons.arrow_left))),
      ),
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 2.h,
              width: 125.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(0.r),topRight:Radius.circular(10.r) 
                ,bottomLeft: Radius.circular(10.r),bottomRight:Radius.circular(0.r) )
              ),
              child: LinearProgressIndicator(
                value: progress1,
                backgroundColor: const Color.fromRGBO(217, 217, 217,0.6),
                color: const Color.fromRGBO(177, 240, 655, 1),
              ),
            ),
            Container(
          height: 2.h,
          width: 125.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(0.r),topRight:Radius.circular(10.r) 
            ,bottomLeft: Radius.circular(10.r),bottomRight:Radius.circular(0.r) )
          ),
          child: LinearProgressIndicator(
            value: progress2,
            backgroundColor: const Color.fromRGBO(217, 217, 217,0.6),
            color: const Color.fromRGBO(177, 240, 655, 1),
          ),
        ),
        Container(
          height: 2.h,
          width: 125.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(0.r),topRight:Radius.circular(10.r) 
            ,bottomLeft: Radius.circular(10.r),bottomRight:Radius.circular(0.r) )
          ),
          child: LinearProgressIndicator(
            value: progress3,
            backgroundColor: const Color.fromRGBO(217, 217, 217,0.6),
            color: const Color.fromRGBO(177, 240, 655, 1),
          ),
        ),
          ],
        ),
        
        Padding(
          padding:  EdgeInsets.only(left: 24.w,top: 20.h),
          child: Container(
           
            child:  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Step 1",style: CustomTheme.theme.textTheme.headlineMedium,),
                Text("Tell us about your event",style: CustomTheme.theme.textTheme.displayLarge!.copyWith(fontSize: 20.sp),),
                SizedBox(
                  height: 36.h,
                  width: 266.w,
                  child: Text("Maximize your outreach with our intuitive email marketing tool. Design stunning emails.",style: CustomTheme.theme.textTheme.bodySmall,),
                ),
                SizedBox(height: 10.h,),
                const TextInputFormWidget(title: 'Company Name/Host', hintText: 'Company Name'),

                SizedBox(height: 10.h,),
                const TextInputFormWidget(title: 'Which of these best suits your event!', hintText: 'Select event type'),

                 SizedBox(height: 10.h,),
                const TextInputFormWidget(title:'Event Title', hintText: ''),
                 Container(
      child: Column(
        children: [
          Text('Details your event',style: CustomTheme.theme.textTheme.headlineMedium,),
          Container(
            height: 128.h,
            width: 345.w,
            decoration:  BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10.r)),
              color: const Color.fromRGBO( 55, 55, 55, 1),
            ),
            child: TextFormField(
              
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                border: InputBorder.none,
               
              ),
            ),
          )
        ],
      ),
    )
              ],
            ),
          ),
        ),
      ],
    ),
    );
  }
}