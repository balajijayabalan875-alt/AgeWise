import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'peach_card.dart';

/// Shown on Results or Birthday tabs when no date of birth has been calculated yet.
class EmptyDobNotice extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onSelectDob;

  const EmptyDobNotice({
    super.key,
    required this.title,
    required this.message,
    required this.onSelectDob,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: PeachCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.cake_outlined,
                  size: 40,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: onSelectDob,
                icon: const Icon(Icons.calendar_today_rounded, size: 18),
                label: const Text('Go to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
