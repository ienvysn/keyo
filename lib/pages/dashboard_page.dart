import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:keyo/pages/calendar_page.dart';
import 'package:keyo/pages/home_page.dart';
import 'package:keyo/pages/more_page.dart';
import 'package:keyo/pages/trips_page.dart';
import 'package:keyo/pages/vehicles_page.dart';
import 'package:keyo/widgets/dashboard_item_widget.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const Color _backgroundColor = Color(0xFF131313);
  static const Color _borderColor = Color(0xFF2B2B2B);

  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    CalendarPage(),
    TripsPage(),
    VehiclesPage(),
    MorePage(),
  ];

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return;
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: SizedBox(
        child: Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: _borderColor)),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  DashboardNavItem(
                    icon: LucideIcons.house,
                    label: 'Home',
                    selected: _selectedIndex == 0,
                    onTap: () => _onItemTapped(0),
                  ),
                  DashboardNavItem(
                    icon: LucideIcons.calendar_days,
                    label: 'Calendar',
                    selected: _selectedIndex == 1,
                    onTap: () => _onItemTapped(1),
                  ),
                  DashboardNavItem(
                    icon: LucideIcons.route,
                    label: 'Trips',
                    selected: _selectedIndex == 2,
                    onTap: () => _onItemTapped(2),
                  ),
                  DashboardNavItem(
                    icon: LucideIcons.car_front,
                    label: 'Vehicles',
                    selected: _selectedIndex == 3,
                    onTap: () => _onItemTapped(3),
                  ),
                  DashboardNavItem(
                    icon: LucideIcons.menu,
                    label: 'More',
                    selected: _selectedIndex == 4,
                    onTap: () => _onItemTapped(4),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
