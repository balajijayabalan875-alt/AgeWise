import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../utils/age_calculator.dart';
import '../widgets/empty_dob_notice.dart';
import '../widgets/peach_card.dart';
import 'zodiac_screen.dart';

class ResultsScreen extends StatelessWidget {
  final AgeResult? ageResult;
  final VoidCallback onGoHome;

  const ResultsScreen({
    super.key,
    required this.ageResult,
    required this.onGoHome,
  });

  @override
  Widget build(BuildContext context) {
    if (ageResult == null) {
      return EmptyDobNotice(
        title: 'No Age Calculated Yet',
        message: 'Select your date of birth on the Home tab to see your exact age breakdown.',
        onSelectDob: onGoHome,
      );
    }

    final result = ageResult!;
    final zodiac = AgeCalculator.getZodiacSign(result.dateOfBirth);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Age Results',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'Exact calendar breakdown',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            PeachCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _AgeUnitColumn(
                    value: result.years.toString(),
                    label: 'Years',
                  ),
                  _AgeUnitColumn(
                    value: result.months.toString(),
                    label: 'Months',
                  ),
                  _AgeUnitColumn(value: result.days.toString(), label: 'Days'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            StatTile(
              label: 'Total Days Lived',
              value: '${result.totalDays} days',
              icon: Icons.wb_sunny_outlined,
            ),
            const SizedBox(height: 12),
            StatTile(
              label: 'Total Weeks Lived',
              value: '${result.totalWeeks} weeks',
              icon: Icons.view_week_outlined,
            ),
            const SizedBox(height: 12),
            StatTile(
              label: 'Approx. Total Months Lived',
              value: '${result.approxTotalMonths} months',
              icon: Icons.calendar_view_month_outlined,
            ),
            const SizedBox(height: 12),
            StatTile(
              label: 'Date of Birth',
              value: AgeCalculator.formatDate(result.dateOfBirth),
              icon: Icons.cake_outlined,
            ),
            const SizedBox(height: 12),
            StatTile(
              label: 'Current Date',
              value: AgeCalculator.formatDate(result.currentDate),
              icon: Icons.today_outlined,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ZodiacScreen(zodiac: zodiac),
                    ),
                  );
                },
                icon: const Icon(Icons.auto_awesome_rounded),
                label: Text('View Zodiac Sign (${zodiac.sign})'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AgeUnitColumn extends StatelessWidget {
  final String value;
  final String label;

  const _AgeUnitColumn({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.mainText,
          ),
        ),
      ],
    );
  }
}
