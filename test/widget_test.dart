import 'package:flutter_test/flutter_test.dart';
import 'package:riding_app/app.dart';

void main() {
  testWidgets('Carvia onboarding, browse, details, and booking flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CarviaApp());
    await tester.pump(const Duration(milliseconds: 1200));

    expect(find.text('Drive Your\nDream Car'), findsOneWidget);
    expect(find.text('Explore luxury cars'), findsOneWidget);

    await tester.tap(find.text('Explore luxury cars'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump(const Duration(milliseconds: 900));

    expect(find.text('Available Cars'), findsOneWidget);
    expect(find.text('Lamborghini Huracán'), findsOneWidget);

    await tester.tap(find.text('Lamborghini Huracán'));
    await tester.pump(const Duration(milliseconds: 1000));

    expect(find.text('Book this Lamborghini'), findsOneWidget);
    expect(find.text('Top Speed'), findsOneWidget);

    await tester.tap(find.text('Book this Lamborghini'));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Booking Confirmed'), findsOneWidget);
    expect(find.text('View booking'), findsOneWidget);
  });
}
