import 'package:flutter/material.dart';
import 'package:spoto/property_owner/screens/owner_dashboard_screen.dart';

class UserHomeScreen extends StatelessWidget {
  static const String routeName = '/userHome';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('User Home Screen'),
    );
  }
}

class UserEventsScreen extends StatelessWidget {
  static const String routeName = '/userEvents';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('User Events Screen'),
    );
  }
}

class UserProfileScreen extends StatelessWidget {
  static const String routeName = '/userProfile';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('User Profile Screen'),
    );
  }
}

class OrganizerTab1 extends StatelessWidget {
  static const String routeName = '/organizerDashboard';

  const OrganizerTab1({super.key});

  @override
  Widget build(BuildContext context) {
    return const OwnerDashboardScreen();
  }
}

class OrganizerTab2 extends StatelessWidget {
  static const String routeName = '/organizerEvents';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Organizer Events Screen'),
    );
  }
}

class OrganizerTab3 extends StatelessWidget {
  static const String routeName = '/organizerProfile';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Organizer Profile Screen'),
    );
  }
}
