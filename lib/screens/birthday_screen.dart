import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../utils/age_calculator.dart';
import '../widgets/empty_dob_notice.dart';
import '../widgets/peach_card.dart';

class BirthdayScreen extends StatelessWidget {
  final BirthdayCountdown? countdown;
  final VoidCallback onGoHome;

  const BirthdayScreen({
    super.key,
    required this.countdown,
    required this.onGoHome,
  });

  @override
  Widget build(BuildContext context) {
    if (countdown == null) {
      return EmptyDobNotice(
        title: 'No Birthday Scheduled',
        message: 'Select your date of birth on the Home tab to see your upcoming birthday countdown.',
        onSelectDob: onGoHome,
      );
    }

    final info = countdown!;
    final message = info.isBirthdayToday
        ? 'Happy Birthday! Wishing you a wonderful year ahead!'
        : info.daysRemaining == 1
            ? 'Your birthday is tomorrow! Get ready to celebrate!'
            : 'Every day brings you closer to another joyful celebration.';

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Birthday Countdown',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'Your next special day',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            PeachCard(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.celebration_rounded,
                      size: 48,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    info.isBirthdayToday
                        ? 'Today!'
                        : '${info.daysRemaining}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontSize: 44,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                  ),
                  if (!info.isBirthdayToday) ...[
                    const SizedBox(height: 4),
                    Text(
                      info.daysRemaining == 1 ? 'Day Remaining' : 'Days Remaining',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                  const SizedBox(height: 16),
                  Text(
                    message,
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            StatTile(
              label: 'Upcoming Birthday Date',
              value: AgeCalculator.formatDate(info.nextBirthday),
              icon: Icons.event_available_rounded,
            ),
          ],
        ),
      ),
    );
  }
}
