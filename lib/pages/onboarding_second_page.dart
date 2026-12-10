import 'package:material_ui/material_ui.dart';
import 'package:keyo/pages/onbaording_third_page.dart';
import 'package:keyo/widgets/onboarding_page_widget.dart';

class OnboardingSecond extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      section: 'EVERYDAY TRIPS, ORGANIZED',
      heading_1: 'Every trip,',
      heading_2: 'Under control.',
      subtext_1: 'Keep pickups, returns and trip details organized,',
      subtext_2: 'from start to finish.',
      path: 'assets/images/onboarding_2_image.svg',
      currentPage: 2,
      onNext: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const OnbaordingThirdPage()),
        );
      },
    );
  }
}

