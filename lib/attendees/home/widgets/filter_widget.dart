import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilterListView extends StatefulWidget {
  const FilterListView({super.key});

  @override
  _FilterListViewState createState() => _FilterListViewState();
}

class _FilterListViewState extends State<FilterListView> {
  Set<int> selectedIndices = {0}; // To track multiple selected indices

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32.h,
      width: double.infinity,
      margin: EdgeInsets.only(left: 26.w, top: 8.h),
      child: ListView.builder(
        itemCount: 5, // Change this as per your data
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          bool isSelected = selectedIndices.contains(index);
          return GestureDetector(
            onTap: () {
              setState(() {
                if (isSelected) {
                  selectedIndices.remove(index); // Unselect if already selected
                } else {
                  selectedIndices.add(index); // Select if not selected
                }
              });
            },
            child: Container(
              alignment: Alignment.center,
              height: 32.h,
              width: 94.w,
              margin: EdgeInsets.only(left: 16.w),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(22, 22, 22, 1),
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
                border: Border(
                  bottom: BorderSide(
                    color: isSelected
                        ? const Color.fromRGBO(166, 122, 235, 1) // Selected border color
                        : Colors.grey, // Unselected border color
                    width: 1.5.w,
                  ),
                ),
              ),
              child: const Center(child: Text("Comedy Clubs")), // Update label dynamically if needed
            ),
          );
        },
      ),
    );
  }
}
