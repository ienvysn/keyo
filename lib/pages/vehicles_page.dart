import 'package:keyo/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class VehiclesPage extends StatelessWidget {
  const VehiclesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Vehicles',
        style: TextStyle(color: AppColors.textWhite, fontSize: 20),
      ),
    );
  }
}
