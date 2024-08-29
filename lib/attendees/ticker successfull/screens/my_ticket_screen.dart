import 'package:flutter/material.dart';
import 'package:spoto/utils/theme.dart';
import 'package:spoto/attendees/ticker%20successfull/widgets/booking_card_widget.dart';
import 'package:spoto/attendees/ticker%20successfull/widgets/ticket_look_widget.dart';


class MyTicketScreen extends StatelessWidget {
  final String ?eventTime;
  final String ?eventDate;
  const MyTicketScreen({super.key, this.eventTime, this.eventDate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("My Ticket",style: CustomTheme.theme.textTheme.displayLarge,),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            BookingCardWidget(eventDate: eventDate!,eventTime: eventTime!,),
            const TicketLookWidget(),
          ],
        ),
      ),
    );
  }
}