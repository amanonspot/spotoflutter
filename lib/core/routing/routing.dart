import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spoto/property_owner/screens/owner_dashboard_screen.dart';
import 'package:spoto/property_owner/screens/owner_landing_screen.dart';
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

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'shell');

// Old code
class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: OwnerLandingScreen.routeName,
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        redirect: (_, __) => OwnerLandingScreen.routeName,
      ),
      GoRoute(
        path: SignInScreen.routeName,
        builder: (BuildContext context, GoRouterState state) =>
            const SignInScreen(),
      ),
      GoRoute(
        path: OwnerLandingScreen.routeName,
        pageBuilder: (BuildContext context, GoRouterState state) =>
            _ownerTransitionPage(
          state: state,
          child: const OwnerLandingScreen(),
        ),
      ),
      GoRoute(
        path: OwnerDashboardScreen.routeName,
        pageBuilder: (BuildContext context, GoRouterState state) =>
            _ownerTransitionPage(
          state: state,
          child: const OwnerDashboardScreen(),
        ),
      ),
      GoRoute(
        path: PropertyListingFlowScreen.routeName,
        pageBuilder: (BuildContext context, GoRouterState state) =>
            _ownerTransitionPage(
          state: state,
          child: const PropertyListingFlowScreen(),
        ),
      ),
      GoRoute(
        path: PropertyUnderReviewScreen.routeName,
        pageBuilder: (BuildContext context, GoRouterState state) =>
            _ownerTransitionPage(
          state: state,
          child: const PropertyUnderReviewScreen(),
        ),
      ),
      GoRoute(
        path: PropertyListingPreviewScreen.routeName,
        pageBuilder: (BuildContext context, GoRouterState state) =>
            _ownerTransitionPage(
          state: state,
          child: const PropertyListingPreviewScreen(),
        ),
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

CustomTransitionPage<void> _ownerTransitionPage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final fade = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      final slide = Tween<Offset>(
        begin: const Offset(0.04, 0),
        end: Offset.zero,
      ).animate(fade);
      return FadeTransition(
        opacity: fade,
        child: SlideTransition(
          position: slide,
          child: child,
        ),
      );
    },
  );
}
