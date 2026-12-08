import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:keyo/pages/login_page.dart';
import 'package:keyo/pages/onboarding_first_page.dart';
import 'package:keyo/pages/onboarding_second_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        // Applies Inter across all default Material text styles
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
      ),
      home: const OnboardingPage(),
    );
  }
}
