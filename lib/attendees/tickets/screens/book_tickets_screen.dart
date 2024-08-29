import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/ticker%20successfull/screens/my_ticket_screen.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/attendees/tickets/widgets/book_ticket_card_widget.dart';
import 'package:spoto/attendees/tickets/widgets/savings_corner_widget.dart';
import 'package:spoto/attendees/tickets/widgets/terms_and_conditions_widget.dart';
import 'package:spoto/attendees/tickets/widgets/your_details_widget.dart';

class BookTicketsScreen extends StatelessWidget {
  const BookTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(6, 6, 6, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(6, 6, 6, 1),
        title: Text(
          "Jazz DJ and Hip-Hop",
          style: CustomTheme.theme.textTheme.displayLarge,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Text(
                "Tickets",
                style: CustomTheme.theme.textTheme.displayLarge,
              ),
            ),
            Container(
                margin: EdgeInsets.only(left: 25.w),
                child: Text(
                  'Phase 1 Ends soon',
                  style: CustomTheme.theme.textTheme.titleMedium,
                )),
            const BookTicketCardWidget(progress: 92),
            SizedBox(
              height: 5.h,
            ),
            const BookTicketCardWidget(progress: 22),
            Text(
              'Savings  Corner',
              style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
            ),
            SizedBox(
              height: 15.h,
            ),
            const SavingsCornerWidget(),
            SizedBox(
              height: 15.h,
            ),
            Text(
              'Your Details',
              style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
            ),
            SizedBox(
              height: 15.h,
            ),
            const YourDetailsWidget(),
            SizedBox(
              height: 15.h,
            ),
            Text(
              'Terms and Conditions',
              style: CustomTheme.theme.textTheme.displayLarge?.copyWith(),
            ),
            SizedBox(
              height: 15.h,
            ),
            const TermsAndConditionsWidget(),
            SizedBox(
              height: 15.h,
            ),
            Container(
              height: 50.h,
              width: 341.w,
              margin: EdgeInsets.symmetric(horizontal: 26.w),
              decoration: BoxDecoration(
                  color: const Color.fromRGBO(0, 0, 0, 0.1),
                  borderRadius: BorderRadius.all(Radius.circular(4.r))),
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                      return const MyTicketScreen(
                        eventDate: '05/05/2024',
                        eventTime: '02:20:09 IST',
                      );
                    }));
                  },
                  child: const Text("Confirm Booking")),
            ),
            SizedBox(
              height: 50.h,
            ),
          ],
        ),
      ),
    );
  }
}
