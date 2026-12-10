import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:keyo/pages/login_page.dart';
import 'package:keyo/pages/onboarding_first_page.dart';
import 'package:keyo/pages/onboarding_second_page.dart';
import 'package:material_ui/material_ui.dart';

class _AppPageTransitionsBuilder extends FadeForwardsPageTransitionsBuilder {
  const _AppPageTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 500);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(

        canvasColor: const Color(0xFF131313),
        colorScheme: const ColorScheme.dark(
          surface: Color(0xFF131313),
        ),
        scaffoldBackgroundColor: const Color(0xFF131313),
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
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
