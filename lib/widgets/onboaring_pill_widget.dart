import 'package:material_ui/material_ui.dart';

class OnboardingPill extends StatelessWidget {
  const new({
    required this.currentPage,
    super.key,
  });
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildPill(1),
        const SizedBox(width: 12),
        _buildPill(2),
        const SizedBox(width: 12),
        _buildPill(3),
      ],
    );
  }

  Widget _buildPill(int page) {
    final isActive = currentPage == page;

    return Container(
      width: isActive ? 45 : 12,
      height: 12,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF6BA6F5) : const Color(0xFF4A4A4A),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
