import 'package:keyo/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPill extends StatelessWidget {
  const OnboardingPill({
    required this.currentPage,
    super.key,
  });

  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildPill(1),
        const SizedBox(width: 12),
        buildPill(2),
        const SizedBox(width: 12),
        buildPill(3),
      ],
    );
  }

  Widget buildPill(int page) {
    final isActive = currentPage == page;
    return Container(
      width: isActive ? 45 : 12,
      height: 12,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryLight : AppColors.inactivePill,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
