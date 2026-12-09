import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:riding_app/app.dart';

void main() {
  testWidgets(
    'Carvia full luxury flow: onboarding -> browse -> details -> booking -> digital key',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        LiquidGlassWidgets.wrap(
          brightnessResolver: Theme.maybeBrightnessOf,
          child: const CarviaApp(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 1400));

      expect(find.text('Drive Your'), findsOneWidget);
      expect(find.text('Dream Car'), findsOneWidget);
      expect(find.text('Explore luxury cars'), findsOneWidget);

      await tester.tap(find.text('Explore luxury cars'));
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pump(const Duration(milliseconds: 1000));

      expect(find.text('Available Cars'), findsOneWidget);
      expect(find.text('Lamborghini Huracán'), findsOneWidget);

      await tester.tap(find.text('Lamborghini Huracán'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('Book this Lamborghini'), findsOneWidget);
      expect(find.text('Top Speed'), findsOneWidget);

      await tester.tap(find.text('Book this Lamborghini'));
      await tester.pump(const Duration(milliseconds: 750));

      expect(find.text('Booking Confirmed'), findsOneWidget);
      expect(find.text('View Digital Key'), findsOneWidget);

      await tester.tap(find.text('View Digital Key'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('CARVIA DIGITAL KEY'), findsOneWidget);
      expect(find.text('Locked'), findsOneWidget);

      await tester.tap(find.text('Locked'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Unlock'), findsOneWidget);
    },
  );
}
