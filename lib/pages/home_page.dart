import 'package:keyo/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Home',
        style: TextStyle(color: AppColors.textWhite, fontSize: 20),
      ),
    );
  }
}
