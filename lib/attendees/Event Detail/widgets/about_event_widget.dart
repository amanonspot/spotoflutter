import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class AboutEventWidget extends StatefulWidget {
  final String about;

  const AboutEventWidget({
    super.key,
    required this.about,
  });

  @override
  State<AboutEventWidget> createState() => _AboutEventWidgetState();
}

class _AboutEventWidgetState extends State<AboutEventWidget> {
  bool isExpanded = false; // Move isExpanded here

  @override
  Widget build(BuildContext context) {
    // Set the maximum number of characters to display when truncated
    const int maxChars = 320;
    String shortText = widget.about.length > maxChars
        ? '${widget.about.substring(0, maxChars)}...' // Append ellipsis if truncated
        : widget.about;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isExpanded ? widget.about :
           shortText,
          style:TextStyle(fontSize: 12.sp,fontWeight: FontWeight.w300,color: Colors.black), // Adjust font size if needed
        ),
        TextButton(
          onPressed: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Text(
            isExpanded ? 'See less' : 'See more',
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.underline,
              decorationColor:  const Color.fromRGBO(137, 114, 254, 1),
              decorationThickness: 1.0, // Adjust thickness if needed
            ),
          ),
        ),
      ],
    );
  }
}
