import 'package:keyo/pages/onboarding_first_page.dart';
import 'package:keyo/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.dark,
      home: const OnboardingPage(),
    );
  }
}
