import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:keyo/pages/calendar_page.dart';
import 'package:keyo/pages/home_page.dart';
import 'package:keyo/pages/more_page.dart';
import 'package:keyo/pages/trips_page.dart';
import 'package:keyo/pages/vehicles_page.dart';
import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/widgets/dashboard_item_widget.dart';
import 'package:keyo/widgets/headers.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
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
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppHeader(
              avatarInitials: 'RK',
              onNotificationsTap: () {},
              onProfileTap: () {},
            ),
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: _pages,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 72,
            child: Row(
              children: [
                Expanded(
                  child: DashboardNavItem(
                    icon: LucideIcons.house,
                    label: 'Home',
                    selected: _selectedIndex == 0,
                    onTap: () => _onItemTapped(0),
                  ),
                ),
                Expanded(
                  child: DashboardNavItem(
                    icon: LucideIcons.calendar_days,
                    label: 'Calendar',
                    selected: _selectedIndex == 1,
                    onTap: () => _onItemTapped(1),
                  ),
                ),
                Expanded(
                  child: DashboardNavItem(
                    icon: LucideIcons.route,
                    label: 'Trips',
                    selected: _selectedIndex == 2,
                    onTap: () => _onItemTapped(2),
                  ),
                ),
                Expanded(
                  child: DashboardNavItem(
                    icon: LucideIcons.car_front,
                    label: 'Vehicles',
                    selected: _selectedIndex == 3,
                    onTap: () => _onItemTapped(3),
                  ),
                ),
                Expanded(
                  child: DashboardNavItem(
                    icon: LucideIcons.menu,
                    label: 'More',
                    selected: _selectedIndex == 4,
                    onTap: () => _onItemTapped(4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
