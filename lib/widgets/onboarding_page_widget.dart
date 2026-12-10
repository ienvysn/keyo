import 'package:flutter_svg/svg.dart';
import 'package:keyo/widgets/blue_button_widget.dart';
import 'package:keyo/widgets/onboaring_pill_widget.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingWidget extends StatelessWidget {
  const new({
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),

      backgroundColor: const Color(0xFF131313),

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
              style: TextStyle(color: Color(0xFF68A4EC), fontSize: 12),
            ),

            SizedBox(height: 10),
            Text(
              heading_1,
              style: TextStyle(
                color: Color(0xFFDEDEDE),
                fontSize: 32,
                fontWeight: .w600,
              ),
            ),
            Text(
              heading_2,
              style: TextStyle(
                color: Color(0xFFDEDEDE),
                fontSize: 32,
                fontWeight: .w600,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              subtext_1,
              style: TextStyle(
                color: Color(0xa5a5a5a5),
                fontSize: 14,
              ),
            ),
            Text(
              subtext_2,
              style: TextStyle(color: Color(0xb1b1b1b1), fontSize: 14),
            ),

            SizedBox(
              height: 50,
            ),
            OnboardingPill(currentPage: currentPage),
            SizedBox(
              height: 25,
            ),
            BlueButton(lable: "Next", onPressed: onNext),
          ],
        ),
      ),
    );
  }
}
