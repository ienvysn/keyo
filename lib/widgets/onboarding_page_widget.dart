import 'package:flutter_svg/svg.dart';
import 'package:keyo/widgets/blue_button_widget.dart';
import 'package:keyo/widgets/onboaring_pill_widget.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingWidget extends StatelessWidget {
  const OnboardingWidget({
    super.key,
    required this.section,
    required this.heading_1,
    required this.heading_2,
    required this.subtext_1,
    required this.subtext_2,
    required this.path,
    required this.currentPage,
    required this.onNext,
  });

  final String section;
  final String heading_1;
  final String heading_2;
  final String subtext_1;
  final String subtext_2;
  final String path;
  final int currentPage;
  final VoidCallback onNext;

  static const Color _backgroundColor = Color(0xFF131313);
  static const Color _sectionColor = Color(0xFF68A4EC);
  static const Color _headingColor = Color(0xFFDEDEDE);
  static const Color _subtextColor = Color(0xFFA5A5A5);
  static const Color _subtextColor2 = Color(0xFFB1B1B1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(
          top: 140,
          left: 20,
          right: 20,
        ),
        child: Column(
          children: [
            SvgPicture.asset(
              path,
              height: 350,
            ),
            Text(
              section,
              style: const TextStyle(color: _sectionColor, fontSize: 12),
            ),
            const SizedBox(height: 10),
            Text(
              heading_1,
              style: const TextStyle(
                color: _headingColor,
                fontSize: 32,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              heading_2,
              style: const TextStyle(
                color: _headingColor,
                fontSize: 32,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              subtext_1,
              style: const TextStyle(
                color: _subtextColor,
                fontSize: 14,
              ),
            ),
            Text(
              subtext_2,
              style: const TextStyle(color: _subtextColor2, fontSize: 14),
            ),
            const SizedBox(height: 50),
            OnboardingPill(currentPage: currentPage),
            const SizedBox(height: 25),
            BlueButton(lable: "Next", onPressed: onNext),
          ],
        ),
      ),
    );
  }
}
