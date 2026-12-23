import 'package:material_ui/material_ui.dart';

class OnboardingPill extends StatelessWidget {
  const OnboardingPill({
    required this.currentPage,
    super.key,
  });

  final int currentPage;

  static const Color _activeColor = Color(0xFF6BA6F5);
  static const Color _inactiveColor = Color(0xFF4A4A4A);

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
        color: isActive ? _activeColor : _inactiveColor,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
