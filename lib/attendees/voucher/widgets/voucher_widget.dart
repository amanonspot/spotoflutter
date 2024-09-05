// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/utils/theme.dart';

class VoucherWidget extends StatefulWidget {
  
  const VoucherWidget({
    super.key,
  
  });

  @override
  State<VoucherWidget> createState() => _CouponsWidgetState();
}

class _CouponsWidgetState extends State<VoucherWidget> {
  bool _showImage = false; // Flag to show or hide the image

  void _showBottomSheet() {
    setState(() {
      _showImage = true; // Show the image when bottom sheet is opened
    });

    showModalBottomSheet(
      context: context,
      isDismissible: true, // Allow the user to dismiss the bottom sheet
      builder: (BuildContext context) {
        return Container(
          height: 300, // Adjust the height as needed
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
          child: const Center(
            child: Text(
              'This is a modal bottom sheet',
              style: TextStyle(fontSize: 18),
            ),
          ),
        );
      },
    ).whenComplete(() {
      setState(() {
        _showImage = false; // Hide the image when bottom sheet is closed
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 295.w,
          height: 128.h,
          decoration: BoxDecoration(
            color: const Color.fromRGBO(177, 240, 65, 1),
            borderRadius: BorderRadius.all(Radius.circular(10.r)),
            border: const Border(bottom: BorderSide()),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      './assets/auth/spotologo.png',
                      height: 45.h,
                      width: 60.w,
                    ),
                    Image.asset(
                      './assets/attendies/coins.png',
                      height: 54.h,
                      width: 54.w,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 39.h,
                      width: 144.w,
                      child: Text(
                        "Get 20% Off on your first ride!",
                        style: CustomTheme.theme.textTheme.headlineMedium,
                      ),
                    ),
                    Container(
                      height: 24.h,
                      width: 110.w,
                      margin: EdgeInsets.only(right: 3.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4.r)),
                      ),
                      child: ElevatedButton(
                        onPressed: _showBottomSheet,
                        child: Text(
                          "Redeem",
                          style: CustomTheme.theme.textTheme.labelLarge,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Conditionally display the image on top of the other content
        if (_showImage)
          Positioned(
            child: Image.network(
              'https://via.placeholder.com/150', // Replace with your image URL or asset path
              width: 150,
              height: 150,
            ),
          ),
      ],
    );
  }
}
