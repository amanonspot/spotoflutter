import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'authentication/app_cubit.dart';
import 'authentication/screens/allscreens.dart';
import 'tabs/tab1.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    // Navigate to the appropriate tab based on the current app mode
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appMode = context.read<AppCubit>().state;
      if (appMode == AppMode.user) {
        GoRouter.of(context).go(Tab1.routeName);
      } else {
        GoRouter.of(context)
            .go(OrganizerTab1.routeName); // Different route for Organizer
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppMode>(
      listener: (context, appMode) {
        print('Home Listened');
        // Navigate to the appropriate tab when the mode changes
        if (appMode == AppMode.user) {
          GoRouter.of(context).go(Tab1.routeName);
        } else {
          GoRouter.of(context)
              .go(OrganizerTab1.routeName); // Different route for Organizer
        }
      },
      builder: (context, appMode) {
        return Scaffold(
          body: Center(
            child: Text(
              'Current Mode: ${appMode == AppMode.user ? 'User' : 'Organizer'}',
            ),
          ),
        );
      },
    );
  }
}
