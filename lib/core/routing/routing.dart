import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spoto/property_owner/screens/property_listing_flow_screen.dart';
import 'package:spoto/property_owner/screens/property_listing_preview_screen.dart';
import 'package:spoto/property_owner/screens/property_under_review_screen.dart';

import '../../authentication/screens/allscreens.dart';
import '../../authentication/screens/sign_in_screen.dart';
import '../../navbar.dart';
import '../../tabs/tab1.dart';
import '../../tabs/tab2.dart';
import '../../tabs/tab3.dart';
import '../../tabs/tab4.dart';
import '../../tabs/tab5.dart';
import '../../wrapper.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'shell');

// Old code
class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          final args = state.extra as Map<String, dynamic>? ?? {};

          final appOpen =
              args.containsKey('appOpen') ? args['appOpen'] as bool : null;
          return Wrapper(
            appOpen: appOpen,
          );
        },
      ),
      GoRoute(
        path: SignInScreen.routeName,
        builder: (BuildContext context, GoRouterState state) =>
            const SignInScreen(),
      ),
      GoRoute(
        path: PropertyListingFlowScreen.routeName,
        builder: (BuildContext context, GoRouterState state) =>
            const PropertyListingFlowScreen(),
      ),
      GoRoute(
        path: PropertyUnderReviewScreen.routeName,
        builder: (BuildContext context, GoRouterState state) =>
            const PropertyUnderReviewScreen(),
      ),
      GoRoute(
        path: PropertyListingPreviewScreen.routeName,
        builder: (BuildContext context, GoRouterState state) =>
            const PropertyListingPreviewScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (BuildContext context, GoRouterState state, Widget child) {
          return ScaffoldWithCustomNavBar(child: child);
        },
        routes: <RouteBase>[
          GoRoute(
              path: Tab1.routeName,
              builder: (BuildContext context, GoRouterState state) =>
                  const Tab1(),
              routes: const <RouteBase>[]),
          GoRoute(
            path: Tab2.routeName,
            builder: (BuildContext context, GoRouterState state) =>
                const Tab2(),
            routes: const <RouteBase>[
              // GoRoute(
              //   path: ReportsIndividualReportPage.routeName,
              //   name: ReportsIndividualReportPage.routeName,
              //   builder: (context, state) => ReportsIndividualReportPage(
              //     uiObjectModel: state.extra != null
              //         ? state.extra! as ReportsIndividualReportsUiObjectModel
              //         : ReportsIndividualReportsUiObjectModel(
              //             reportsModel: ReportsModel(id: 1),
              //           ),
              //   ),
              // ),
            ],
          ),
          GoRoute(
            path: Tab3.routeName,
            name: Tab3.routeName,
            builder: (BuildContext context, GoRouterState state) =>
                const Tab3(),
            routes: const <RouteBase>[],
          ),
          GoRoute(
            path: Tab4.routeName,
            builder: (BuildContext context, GoRouterState state) =>
                const Tab4(),
            routes: const <RouteBase>[],
          ),
          GoRoute(
            path: OrganizerTab1.routeName,
            builder: (BuildContext context, GoRouterState state) =>
                const OrganizerTab1(),
          ),
          GoRoute(
            path: OrganizerTab2.routeName,
            builder: (BuildContext context, GoRouterState state) =>
                OrganizerTab2(),
          ),
          GoRoute(
            path: OrganizerTab3.routeName,
            builder: (BuildContext context, GoRouterState state) =>
                OrganizerTab3(),
          ),
        ],
      ),
    ],
  );
}
