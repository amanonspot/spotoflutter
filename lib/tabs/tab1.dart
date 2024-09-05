import 'package:flutter/material.dart';

import '../attendees/home/screens/dashboard.dart';

class Tab1 extends StatefulWidget {
  const Tab1({super.key});
  static const routeName = '/Tab1';
  @override
  State<Tab1> createState() => _Tab1State();
}

class _Tab1State extends State<Tab1> {
  @override
  Widget build(BuildContext context) {
    return const Dashboard();
  }
}
