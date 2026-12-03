import 'package:material_ui/material_ui.dart';

import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AgeWiseApp());
}

class AgeWiseApp extends StatelessWidget {
  final Duration splashDuration;

  const AgeWiseApp({
    super.key,
    this.splashDuration = const Duration(seconds: 2),
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgeWise – Smart Age Calculator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: SplashScreen(splashDuration: splashDuration),
    );
  }
}
