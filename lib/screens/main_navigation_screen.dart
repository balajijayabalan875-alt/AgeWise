import 'package:material_ui/material_ui.dart';
import '../utils/age_calculator.dart';
import 'about_screen.dart';
import 'birthday_screen.dart';
import 'home_screen.dart';
import 'results_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  DateTime? _selectedDob;
  AgeResult? _ageResult;
  BirthdayCountdown? _birthdayCountdown;

  void _onDobSelected(DateTime dob) {
    setState(() {
      _selectedDob = dob;
    });
  }

  void _calculateAge() {
    if (_selectedDob == null) return;
    try {
      final result = AgeCalculator.calculateAge(_selectedDob!);
      final countdown = AgeCalculator.calculateBirthdayCountdown(_selectedDob!);
      setState(() {
        _ageResult = result;
        _birthdayCountdown = countdown;
        _currentIndex = 1; // Switch to Results tab
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  void _reset() {
    setState(() {
      _selectedDob = null;
      _ageResult = null;
      _birthdayCountdown = null;
    });
  }

  void _goHome() {
    setState(() {
      _currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        selectedDob: _selectedDob,
        onDobSelected: _onDobSelected,
        onCalculate: _calculateAge,
        onReset: _reset,
      ),
      ResultsScreen(
        ageResult: _ageResult,
        onGoHome: _goHome,
      ),
      BirthdayScreen(
        countdown: _birthdayCountdown,
        onGoHome: _goHome,
      ),
      const AboutScreen(),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: screens[_currentIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics_rounded),
            label: 'Results',
          ),
          NavigationDestination(
            icon: Icon(Icons.cake_outlined),
            selectedIcon: Icon(Icons.cake_rounded),
            label: 'Birthday',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline_rounded),
            selectedIcon: Icon(Icons.info_rounded),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
