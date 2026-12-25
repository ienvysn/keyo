import 'package:keyo/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Calendar',
        style: TextStyle(color: AppColors.textWhite, fontSize: 20),
      ),
    );
  }
}
