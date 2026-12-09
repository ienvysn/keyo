import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:keyo/widgets/dashboard_item.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131313),
      // appBar: AppBar(
      //   title: Text("Dashbaord"),

      // ),
      body: const SizedBox.expand(),
      bottomNavigationBar: SizedBox(
        child: Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0xFF3A3A3A))),
          ),
          child: SafeArea(
            child: Padding(
              padding: .all(10),
              child: Row(
                mainAxisAlignment: .spaceAround,
                children: [
                  DashboardNavItem(icon: LucideIcons.house, label: 'Home'),
                  DashboardNavItem(
                    icon: LucideIcons.calendar_days,
                    label: 'Calendar',
                  ),
                  DashboardNavItem(icon: LucideIcons.route, label: 'Trips'),
                  DashboardNavItem(
                    icon: LucideIcons.car_front,
                    label: 'Vehicles',
                  ),
                  DashboardNavItem(icon: LucideIcons.menu, label: 'More'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
