import 'package:flutter/material.dart';

class TicketWidget extends StatelessWidget {
  const TicketWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
              color: const Color.fromRGBO(22, 22, 22, 1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    color: const Color.fromRGBO(149, 117, 205, 1),
                    padding: const EdgeInsets.all(16),
                    child: const Column(
                      children: [
                        Text(
                          '05/05/2024 | 02:20:09 IST',
                          style: TextStyle(color: Colors.white),
                        ),
                        Text(
                          'Your booking is confirmed.',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),


                  
                ],
              
            
          ),
        
      
    );
  }
}
