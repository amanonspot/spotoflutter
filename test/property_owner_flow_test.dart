import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:spoto/property_owner/cubit/property_owner_cubit.dart';
import 'package:spoto/property_owner/screens/owner_dashboard_screen.dart';
import 'package:spoto/property_owner/screens/property_listing_flow_screen.dart';
import 'package:spoto/property_owner/screens/property_listing_preview_screen.dart';
import 'package:spoto/property_owner/screens/property_under_review_screen.dart';

void main() {
  Widget buildTestApp({
    required PropertyOwnerCubit cubit,
    required String initialLocation,
  }) {
    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: OwnerDashboardScreen.routeName,
          builder: (_, __) => const OwnerDashboardScreen(),
        ),
        GoRoute(
          path: PropertyListingFlowScreen.routeName,
          builder: (_, __) => const PropertyListingFlowScreen(),
        ),
        GoRoute(
          path: PropertyUnderReviewScreen.routeName,
          builder: (_, __) => const PropertyUnderReviewScreen(),
        ),
        GoRoute(
          path: PropertyListingPreviewScreen.routeName,
          builder: (_, __) => const PropertyListingPreviewScreen(),
        ),
      ],
    );
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (_, __) {
        return BlocProvider.value(
          value: cubit,
          child: MaterialApp.router(routerConfig: router),
        );
      },
    );
  }

  testWidgets('dashboard CTA opens listing flow', (tester) async {
    final cubit = PropertyOwnerCubit();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: OwnerDashboardScreen.routeName,
      ),
    );

    await tester.tap(find.byKey(const Key('list_property_cta')));
    await tester.pumpAndSettle();

    expect(find.text('Select Property Type'), findsOneWidget);
  });

  testWidgets('required property type gates next button', (tester) async {
    final cubit = PropertyOwnerCubit()..startNewListing();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );

    ElevatedButton nextButton = tester.widget(find.byKey(const Key('property_next_button')));
    expect(nextButton.onPressed, isNull);

    await tester.tap(find.byKey(const Key('property_type_Individual House')));
    await tester.pumpAndSettle();

    nextButton = tester.widget(find.byKey(const Key('property_next_button')));
    expect(nextButton.onPressed, isNotNull);
  });

  testWidgets('custom keyword add and remove updates chips', (tester) async {
    final cubit = PropertyOwnerCubit()
      ..startNewListing()
      ..setStep(2);
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );

    await tester.enterText(find.byKey(const Key('custom_keyword_input')), 'Sky Deck');
    await tester.tap(find.byKey(const Key('add_custom_keyword_button')));
    await tester.pumpAndSettle();
    expect(find.text('Sky Deck'), findsOneWidget);

    cubit.removeKeyword('Sky Deck');
    await tester.pumpAndSettle();
    expect(find.text('Sky Deck'), findsNothing);
  });

  testWidgets('edit action opens prefilled listing flow', (tester) async {
    final cubit = PropertyOwnerCubit();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: OwnerDashboardScreen.routeName,
      ),
    );

    await tester.tap(find.byKey(const Key('edit_listing_button')));
    await tester.pumpAndSettle();

    expect(find.text('Select Property Type'), findsOneWidget);
    final nextButton = tester.widget<ElevatedButton>(find.byKey(const Key('property_next_button')));
    expect(nextButton.onPressed, isNotNull);
  });

  testWidgets('submit on final step routes to under review screen', (tester) async {
    final cubit = PropertyOwnerCubit()
      ..startEditingListing()
      ..setStep(5)
      ..updateOwnerName('Aman')
      ..updatePhoneNumber('9876543210');
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );

    await tester.tap(find.byKey(const Key('property_next_button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('under_review_title')), findsOneWidget);
    expect(find.textContaining('under Review'), findsOneWidget);
  });

  testWidgets('dashboard renders listing and tenant sections', (tester) async {
    final cubit = PropertyOwnerCubit();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: OwnerDashboardScreen.routeName,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Current Listing'), findsOneWidget);
    expect(find.byKey(const Key('tenant_leads_section')), findsOneWidget);
  });
}
