import 'package:keyo/pages/onboarding_first_page.dart';
import 'package:material_ui/material_ui.dart';

class _AppPageTransitionsBuilder extends FadeForwardsPageTransitionsBuilder {
  const _AppPageTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 500);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color _backgroundColor = Color(0xFF131313);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        canvasColor: _backgroundColor,
        colorScheme: const ColorScheme.dark(
          surface: _backgroundColor,
        ),
        scaffoldBackgroundColor: _backgroundColor,
        fontFamily: 'Inter',
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: _AppPageTransitionsBuilder(),
          },
        ),
      ),
      home: const OnboardingPage(),
    );
  }
}
