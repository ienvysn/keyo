import 'package:keyo/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class TripsPage extends StatelessWidget {
  const TripsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Trips',
        style: TextStyle(color: AppColors.textWhite, fontSize: 20),
      ),
    );
  }
}
