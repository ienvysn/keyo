import 'package:material_ui/material_ui.dart';
import 'package:keyo/pages/login_page.dart';
import 'package:keyo/widgets/onboarding_page_widget.dart';

class OnboardingThirdPage extends StatelessWidget {
  const OnboardingThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      section: 'CARE FOR THE ROAD AHEAD',
      heading_1: 'A little care,',
      heading_2: 'More road ahead..',
      subtext_1: 'Keep upcoming servicing and insurance renewals ',
      subtext_2: 'in view.',
      path: 'assets/images/onboarding_3_image.svg',
      currentPage: 3,
      onNext: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      },
    );
  }
}

