import 'package:flutter/material.dart';

import '../vendor/vendordashboard.dart';

class Tab2 extends StatefulWidget {
  const Tab2({super.key});
  static const routeName = '/Tab2';
  @override
  State<Tab2> createState() => _Tab3State();
}

class _Tab3State extends State<Tab2> {
  @override
  Widget build(BuildContext context) {
    return const VendorDashboard();
  }
}
