import 'package:flutter_test/flutter_test.dart';
import 'package:example/main.dart';
import 'package:example/utils/age_calculator.dart';

void main() {
  group('AgeCalculator unit tests', () {
    test('calculates exact age in years, months, and days', () {
      final dob = DateTime(2000, 3, 15);
      final ref = DateTime(2026, 12, 3);
      final result = AgeCalculator.calculateAge(dob, referenceDate: ref);

      expect(result.years, 26);
      expect(result.months, 8);
      expect(result.days, 18);
      expect(result.totalDays, ref.difference(dob).inDays);
      expect(result.totalWeeks, result.totalDays ~/ 7);
    });

    test('handles leap-year birthday (Feb 29) in non-leap year', () {
      final dob = DateTime(2000, 2, 29);
      final ref = DateTime(2025, 2, 27);
      final countdown = AgeCalculator.calculateBirthdayCountdown(
        dob,
        referenceDate: ref,
      );

      expect(countdown.nextBirthday, DateTime(2025, 2, 28));
      expect(countdown.daysRemaining, 1);
      expect(countdown.isBirthdayToday, isFalse);
    });

    test('identifies zodiac sign correctly', () {
      expect(AgeCalculator.getZodiacSign(DateTime(1998, 3, 25)).sign, 'Aries');
      expect(AgeCalculator.getZodiacSign(DateTime(1995, 8, 10)).sign, 'Leo');
      expect(
        AgeCalculator.getZodiacSign(DateTime(2001, 12, 25)).sign,
        'Capricorn',
      );
    });

    test('throws ArgumentError for future date of birth', () {
      final futureDob = DateTime(2030, 1, 1);
      final ref = DateTime(2026, 12, 3);
      expect(
        () => AgeCalculator.calculateAge(futureDob, referenceDate: ref),
        throwsArgumentError,
      );
    });
  });

  group('AgeWiseApp widget tests', () {
    testWidgets(
      'shows SplashScreen then transitions to HomeScreen and navigates tabs',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const AgeWiseApp(splashDuration: Duration(milliseconds: 100)),
        );

        // Verify Splash Screen content
        expect(find.text('AgeWise'), findsOneWidget);
        expect(find.text('Every year tells a story.'), findsOneWidget);

        // Wait for splash timer and transition animation
        await tester.pump(const Duration(milliseconds: 150));
        await tester.pumpAndSettle();

        // Verify Home Screen content
        expect(find.text('Welcome to AgeWise'), findsOneWidget);
        expect(find.text('Discover your age journey.'), findsOneWidget);
        expect(find.text('Calculate Age'), findsOneWidget);
        expect(find.text('Reset'), findsOneWidget);

        // Navigate to Results tab (empty state)
        await tester.tap(find.text('Results'));
        await tester.pumpAndSettle();
        expect(find.text('No Age Calculated Yet'), findsOneWidget);

        // Navigate to Birthday tab (empty state)
        await tester.tap(find.text('Birthday'));
        await tester.pumpAndSettle();
        expect(find.text('No Birthday Scheduled'), findsOneWidget);

        // Navigate to About tab
        await tester.tap(find.text('About'));
        await tester.pumpAndSettle();
        expect(find.text('About AgeWise'), findsOneWidget);
        expect(find.text('Version 1.0.0'), findsOneWidget);
      },
    );
  });
}
