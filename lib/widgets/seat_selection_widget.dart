import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class SeatSelectionWidget extends StatefulWidget {
  const SeatSelectionWidget({super.key});

  @override
  State<SeatSelectionWidget> createState() => _SeatSelectionWidgetState();
}

class _SeatSelectionWidgetState extends State<SeatSelectionWidget> {
  int selectedIdx = 1;
  @override
  Widget build(BuildContext context) {
    return  Column(

      children: [
        Text("How many seats?",style: CustomTheme.theme.textTheme.displayLarge!.copyWith(color: Colors.black),),
        SizedBox(
          height: 22.h,
          width: 324.w,
        
          child: ListView.builder(scrollDirection: Axis.horizontal,itemCount: 10,itemBuilder: (context,index)
          {
            return GestureDetector(onTap: (){
              setState(() {
                if(selectedIdx == index+1)
                {
                  selectedIdx= -1;
                }
                else{
                  selectedIdx = index+1;
                }
              });
            }, child: Container(
                height: 22.h,
                width: 18.w,
                margin: EdgeInsets.symmetric(horizontal:5.sp),
                decoration: BoxDecoration(
                  color: selectedIdx == index ? const Color.fromRGBO(166, 122, 235,1): Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(22.r))
                ),
              child: Center(child: Text((index+1).toString(),style: CustomTheme.theme.textTheme.displayMedium!.copyWith(color: selectedIdx==index?Colors.white:Colors.black),)),
            ));
          

          }),
        ),
        SizedBox(
          height: 50.h,
          width: 341.w,
          child: ElevatedButton(onPressed: (){}, child:  Text("Select Seats",style: CustomTheme.theme.textTheme.displayLarge,)),
        )
      ],
    );
  }
}