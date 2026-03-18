import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:spoto/property_owner/cubit/property_owner_cubit.dart';
import 'package:spoto/property_owner/models/property_media_item.dart';
import 'package:spoto/property_owner/screens/owner_dashboard_screen.dart';
import 'package:spoto/property_owner/screens/owner_landing_screen.dart';
import 'package:spoto/property_owner/screens/property_listing_flow_screen.dart';
import 'package:spoto/property_owner/screens/property_listing_preview_screen.dart';
import 'package:spoto/property_owner/screens/property_under_review_screen.dart';
import 'package:spoto/property_owner/services/property_media_picker.dart';

class _FakeMediaPicker implements PropertyMediaPicker {
  _FakeMediaPicker(this.items);

  final List<PropertyMediaItem> items;

  @override
  Future<List<PropertyMediaItem>> pickGalleryImages() async => items;
}

void main() {
  Future<void> setPhoneSurface(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1179, 2556);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);
  }

  Future<void> pumpOwnerReady(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pump(const Duration(milliseconds: 120));
  }

  Widget buildTestApp({
    required PropertyOwnerCubit cubit,
    required String initialLocation,
  }) {
    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: OwnerLandingScreen.routeName,
          builder: (_, __) => const OwnerLandingScreen(),
        ),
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

  testWidgets('landing CTA opens listing flow', (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: OwnerLandingScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    expect(find.byKey(const Key('owner_sticky_nav')), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('owner_landing_cta')));
    await tester.tap(find.byKey(const Key('owner_landing_cta')));
    await tester.pumpAndSettle();

    expect(find.text('Select Property Type'), findsOneWidget);
    expect(find.byKey(const Key('owner_sticky_nav')), findsNothing);
  });

  testWidgets('required property type gates next button', (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit()..startNewListing();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    ElevatedButton nextButton =
        tester.widget(find.byKey(const Key('property_next_button')));
    expect(nextButton.onPressed, isNull);

    await tester.tap(find.byKey(const Key('property_type_Individual House')));
    await tester.pumpAndSettle();

    nextButton = tester.widget(find.byKey(const Key('property_next_button')));
    expect(nextButton.onPressed, isNotNull);
  });

  testWidgets('custom keyword add and remove updates chips', (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit()
      ..startNewListing()
      ..setStep(2);
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    await tester.enterText(
        find.byKey(const Key('custom_keyword_input')), 'Sky Deck');
    cubit.setCustomKeywordInput('Sky Deck');
    cubit.addCustomKeyword();
    await tester.pump();
    expect(find.text('Sky Deck'), findsOneWidget);
    expect(cubit.state.draft.keywords.contains('Sky Deck'), isTrue);

    cubit.removeKeyword('Sky Deck');
    await tester.pumpAndSettle();
    expect(cubit.state.draft.keywords.contains('Sky Deck'), isFalse);
  });

  testWidgets('media step starts empty for new listing and upload enables next',
      (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit(
      mediaPicker: _FakeMediaPicker(
        const <PropertyMediaItem>[
          PropertyMediaItem(
            id: 'picked_1',
            path: '/tmp/picked_1.jpg',
            source: PropertyMediaSource.file,
          ),
        ],
      ),
    )
      ..startNewListing()
      ..setStep(2);

    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    expect(find.byKey(const Key('property_media_empty_state')), findsOneWidget);
    ElevatedButton nextButton =
        tester.widget(find.byKey(const Key('property_next_button')));
    expect(nextButton.onPressed, isNull);

    await tester.tap(find.byKey(const Key('add_property_photos_button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('property_media_card_0')), findsOneWidget);
    nextButton = tester.widget(find.byKey(const Key('property_next_button')));
    expect(nextButton.onPressed, isNotNull);
  });

  testWidgets('edit action opens prefilled listing flow', (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: OwnerDashboardScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    await tester.ensureVisible(find.byKey(const Key('edit_listing_button')));
    await tester.tap(find.byKey(const Key('edit_listing_button')));
    await tester.pumpAndSettle();

    expect(find.text('Select Property Type'), findsOneWidget);
    final nextButton = tester
        .widget<ElevatedButton>(find.byKey(const Key('property_next_button')));
    expect(nextButton.onPressed, isNotNull);
    expect(find.byKey(const Key('owner_sticky_nav')), findsNothing);
  });

  testWidgets('submit on final step routes to under review then home',
      (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit()
      ..startEditingListing()
      ..setStep(5)
      ..updateOwnerName('Aman')
      ..updatePhoneNumber('9876543210')
      ..requestOwnerOtp()
      ..updateOwnerOtpInput('0000')
      ..verifyOwnerOtp();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    await tester.tap(find.byKey(const Key('property_next_button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('under_review_title')), findsOneWidget);
    expect(find.byKey(const Key('owner_sticky_nav')), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('review_listing_button')));
    await tester.tap(find.byKey(const Key('review_listing_button')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Welcome'), findsOneWidget);
  });

  testWidgets('back button goes to previous step inside listing flow',
      (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit()
      ..startNewListing()
      ..setStep(3);
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    expect(find.text('Pricing & Availability'), findsOneWidget);
    await tester.tap(find.byKey(const Key('property_form_back_button')));
    await tester.pumpAndSettle();

    expect(cubit.state.currentStep, 2);
    expect(find.text('Cover + Keywords'), findsOneWidget);
  });

  testWidgets('back button on first step exits listing flow', (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: OwnerDashboardScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    await tester.tap(find.byKey(const Key('list_property_cta')));
    await tester.pumpAndSettle();
    expect(find.text('Select Property Type'), findsOneWidget);

    await tester.tap(find.byKey(const Key('property_form_back_button')));
    await tester.pumpAndSettle();

    expect(find.textContaining('Welcome'), findsOneWidget);
    expect(find.byKey(const Key('owner_sticky_nav')), findsOneWidget);
  });

  testWidgets('system back goes to previous step in listing flow',
      (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit()
      ..startNewListing()
      ..setStep(2);
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    expect(cubit.state.currentStep, 2);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(cubit.state.currentStep, 1);
    expect(find.text('Property Details'), findsOneWidget);
  });

  testWidgets('owner step inputs keep readable typed and placeholder sizes',
      (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit()
      ..startNewListing()
      ..setStep(5);
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: PropertyListingFlowScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    final editableFields =
        tester.widgetList<EditableText>(find.byType(EditableText)).toList();
    expect(editableFields, isNotEmpty);
    for (final field in editableFields) {
      expect(field.style.fontSize, greaterThanOrEqualTo(16));
    }

    final ownerNameHint = tester.widget<Text>(find.text('Enter Full Name'));
    expect(ownerNameHint.style?.fontSize, greaterThanOrEqualTo(14));

    final phoneHint = tester.widget<Text>(find.text('Enter mobile number'));
    expect(phoneHint.style?.fontSize, greaterThanOrEqualTo(14));
  });

  testWidgets('dashboard renders listing and tenant sections', (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: OwnerDashboardScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    expect(find.textContaining('Current Listing'), findsOneWidget);
    expect(find.byKey(const Key('tenant_leads_section')), findsOneWidget);
    expect(find.byKey(const Key('owner_sticky_nav')), findsOneWidget);
  });

  testWidgets('unlock consumes one credit and reveals contact actions',
      (tester) async {
    await setPhoneSurface(tester);
    final cubit = PropertyOwnerCubit();
    await tester.pumpWidget(
      buildTestApp(
        cubit: cubit,
        initialLocation: OwnerDashboardScreen.routeName,
      ),
    );
    await pumpOwnerReady(tester);

    expect(find.textContaining('Free Credit : 5 Left'), findsOneWidget);
    expect(find.text('WhatsApp'), findsNothing);

    cubit.unlockLead('lead_aman');
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('WhatsApp'), findsOneWidget);
    expect(find.text('Call'), findsOneWidget);
    expect(find.textContaining('Free Credit : 4 Left'), findsOneWidget);
  });
}
