import 'package:material_ui/material_ui.dart';

class DashboardNavItem extends StatelessWidget {
  const DashboardNavItem({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: const Color(0xFF999999)),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(fontSize: 12.5, color: const Color(0xFF999999)),
        ),
      ],
    );
  }
}
