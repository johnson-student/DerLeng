import 'package:derleng_flutter/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> fillTripForm(WidgetTester t) async {
  await t.enterText(find.byType(TextFormField).first, 'Weekend');
  await t.enterText(find.byType(TextFormField).at(1), 'Phnom Penh');
  await t.tap(find.byType(TextFormField).last);
  await t.pumpAndSettle();
  // Simulate a date range selection independent of the current month.
  final dialog = t.element(find.byType(DateRangePickerDialog));
  Navigator.pop(
    dialog,
    DateTimeRange(start: DateTime(2027), end: DateTime(2027, 1, 2)),
  );
  await t.pumpAndSettle();
  await t.tap(find.text('Save trip'));
  await t.pumpAndSettle();
}

void main() {
  testWidgets('Explore and open a place', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 812);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byType(TextField), 'xyzzy');
    await tester.pumpAndSettle();
    expect(find.text('No places found'), findsOneWidget);
    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();
    expect(find.text('27 places'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'angkor');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Angkor Wat'));
    await tester.pumpAndSettle();
    expect(find.text('Place details'), findsOneWidget);
  });

  testWidgets('Combine filters and reset', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Phnom Penh').last);
    await tester.pumpAndSettle();
    expect(find.text('5 places'), findsOneWidget);
    await tester.ensureVisible(find.text('Temple'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Temple'));
    await tester.pumpAndSettle();
    expect(find.text('1 place'), findsOneWidget);
    expect(find.text('Wat Phnom'), findsOneWidget);
    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();
    expect(find.text('27 places'), findsOneWidget);
  });

  for (final h in [812.0, 640.0]) {
    testWidgets('Save stays reachable with keyboard open at height $h', (
      t,
    ) async {
      t.view.devicePixelRatio = 1;
      t.view.physicalSize = Size(360, h);
      addTearDown(t.view.reset);
      await t.pumpWidget(const MyApp());
      await t.tap(find.text('My Trips'));
      await t.pumpAndSettle();
      await t.tap(find.byTooltip('Create trip'));
      await t.pumpAndSettle();
      await t.tap(find.byType(TextFormField).first);
      t.view.viewInsets = const FakeViewPadding(bottom: 300);
      await t.pumpAndSettle();
      await t.drag(
        find.byType(SingleChildScrollView).first,
        const Offset(0, -240),
      );
      await t.pumpAndSettle();
      expect(find.text('Save trip').hitTestable(), findsOneWidget);
    });
  }

  testWidgets('Trips and Explore', (t) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(520, 900);
    addTearDown(t.view.reset);
    await t.pumpWidget(const MyApp());
    Future<void> tap(Finder f) async {
      if (f.hitTestable().evaluate().isEmpty) await t.ensureVisible(f);
      await t.tap(f);
      await t.pumpAndSettle();
    }

    await tap(find.text('My Trips'));
    await tap(find.byTooltip('Create trip'));
    await tap(find.text('Save trip'));
    expect(find.text('Enter the trip name'), findsOneWidget);
    await fillTripForm(t);
    expect(find.text('Weekend'), findsOneWidget);
    await tap(find.text('Explore'));
    await tap(find.text('Royal Palace'));
    await tap(find.text('Add to trip'));
    await tap(find.text('Weekend'));
    await tap(find.text('Royal Palace'));
    await tap(find.text('Add to trip'));
    expect(find.text('Already added'), findsOneWidget);
    await t.tapAt(const Offset(20, 30));
    await t.pumpAndSettle();
    await t.pageBack();
    await t.pumpAndSettle();
    await tap(find.text('My Trips'));
    await tap(find.text('Weekend'));
    await tap(find.text('Royal Palace'));
    expect(find.text('Already in this trip'), findsOneWidget);
    await t.pageBack();
    await t.pumpAndSettle();
    await tap(find.byTooltip('Remove Royal Palace from trip'));
    expect(find.text('No attractions added yet'), findsOneWidget);
    await tap(find.text('Add attraction'));
    await tap(find.text('Royal Palace'));
    await tap(find.text('Add to trip'));
    expect(find.text('Attractions'), findsOneWidget);
    expect(find.text('Royal Palace'), findsOneWidget);
    await tap(find.byTooltip('Edit trip'));
    await t.enterText(find.byType(TextFormField).first, 'City break');
    await tap(find.text('Save trip'));
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('City break'), findsOneWidget);
    await t.drag(find.text('City break'), const Offset(400, 0));
    await t.pumpAndSettle();
    await tap(find.text('Cancel'));
    expect(find.text('City break'), findsOneWidget);
    await t.drag(find.text('City break'), const Offset(400, 0));
    await t.pumpAndSettle();
    await tap(find.text('Delete'));
    expect(find.text('No trips yet'), findsOneWidget);
  });

  testWidgets('Create a trip from Explore and save the selected attraction', (
    t,
  ) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(520, 900);
    addTearDown(t.view.reset);
    await t.pumpWidget(const MyApp());
    Future<void> tap(Finder f) async {
      if (f.hitTestable().evaluate().isEmpty) await t.ensureVisible(f);
      await t.tap(f);
      await t.pumpAndSettle();
    }

    await tap(find.text('Royal Palace'));
    await tap(find.text('Add to trip'));
    expect(find.text('Create a trip to save this attraction.'), findsOneWidget);
    await tap(find.text('Create trip'));
    await fillTripForm(t);

    await tap(find.text('My Trips'));
    await tap(find.text('Weekend'));
    expect(find.text('Royal Palace'), findsOneWidget);
  });
}
