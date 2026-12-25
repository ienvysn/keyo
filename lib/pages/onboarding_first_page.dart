import 'package:material_ui/material_ui.dart';
import 'package:keyo/pages/onboarding_second_page.dart';
import 'package:keyo/widgets/onboarding_page_widget.dart';

class OnboardingPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      section: 'YOUR FLEET, SIMPLIFIED',
      heading_1: 'Your entire fleet.',
      heading_2: 'One clear view.',
      subtext_1: 'See what’s available, rented out or in maintenance, ',
      subtext_2: 'all in one place.',
      path: 'assets/images/onboarding_1_image.svg',
      currentPage: 1,
      onNext: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const OnboardingSecond()),
        );
      },
    );
  }
}

