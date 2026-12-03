import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../utils/age_calculator.dart';
import '../widgets/peach_card.dart';

class ZodiacScreen extends StatelessWidget {
  final ZodiacInfo zodiac;

  const ZodiacScreen({super.key, required this.zodiac});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zodiac Sign'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              PeachCard(
                child: Column(
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        zodiac.symbol,
                        style: const TextStyle(fontSize: 46),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      zodiac.sign,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      zodiac.dateRange,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.secondaryText,
                          ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      zodiac.description,
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
