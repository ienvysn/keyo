import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/widgets/activity_panel.dart';
import 'package:keyo/widgets/status_legend.dart';
import 'package:keyo/widgets/metric_tile.dart';
import 'package:keyo/widgets/search_controls.dart';
import 'package:keyo/widgets/weekly_revenue_card.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<ActivityEntry> _dueBackEntries = [
    ActivityEntry(
      plate: 'BA 03 AB 1234',
      detail: 'Lavnik  Maharjan · Due 10:00 AM',
      statusColor: AppColors.statusOverdue,
    ),
    ActivityEntry(
      plate: 'BA 05 CD 7788',
      detail: 'Susant KC · Due 6:00 PM',
      statusColor: AppColors.statusToday,
    ),
    ActivityEntry(
      plate: 'LU 01 EF 9021',
      detail: 'Yabesh Thapa · Due 28 Dec',
      statusColor: AppColors.statusSoon,
    ),
  ];

  static const List<ActivityEntry> _pickupEntries = [
    ActivityEntry(
      plate: 'PA 07 GH 5540',
      detail: 'Bikash Yadav · Pickup 11:30 AM',
      statusColor: AppColors.statusPickup,
    ),
    ActivityEntry(
      plate: 'BA 02 IJ 3319',
      detail: 'Vikram 123 · Pickup 4:00 PM',
      statusColor: AppColors.statusPickup,
    ),
  ];

  static const List<ActivityEntry> _dueSoonEntries = [
    ActivityEntry(
      plate: 'BA 09 KL 2210',
      detail: 'Arjun Maharjan · Due 27 Dec',
      statusColor: AppColors.statusSoon,
    ),
    ActivityEntry(
      plate: 'BA 04 MN 6672',
      detail: 'Priyanka karki · Due 31 Dec',
      statusColor: AppColors.statusSoon,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
      children: const [
        SearchControls(
          hintText: 'Search vehicles, trips...',
          buttonLabel: 'New trip',
        ),
        SizedBox(height: 12),
        _FleetSummary(),
        SizedBox(height: 12),
        ActivityPanel(
          heading: 'Due back today',
          legend: [
            StatusLegendItem(
              color: AppColors.statusOverdue,
              label: 'Overdue',
            ),
            StatusLegendItem(color: AppColors.statusToday, label: 'Today'),
            StatusLegendItem(color: AppColors.statusSoon, label: 'Soon'),
          ],
          entries: _dueBackEntries,
        ),
        SizedBox(height: 12),
        ActivityPanel(
          heading: 'Pickups today',
          entries: _pickupEntries,
        ),
        SizedBox(height: 12),
        ActivityPanel(
          heading: 'Due soon',
          entries: _dueSoonEntries,
        ),
        SizedBox(height: 12),
        // WeeklyRevenueCard(
        //   heading: 'Revenue, this week',
        //   adminLabel: 'Admin only',
        //   amount: 'Rs. 48,500',
        //   bars: [48, 64, 40, 72, 56, 84, 96],
        // ),
      ],
    );
  }
}

class _FleetSummary extends StatelessWidget {
  const _FleetSummary();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: MetricTile(label: 'Total vehicles', count: '12'),
              ),
              SizedBox(width: 10),
              Expanded(
                child: MetricTile(
                  label: 'Available',
                  count: '4',
                  countColor: AppColors.statusAvailable,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: MetricTile(
                  label: 'Rented / out',
                  count: '7',
                  countColor: AppColors.primary,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: MetricTile(
                  label: 'In maintenance',
                  count: '1',
                  countColor: AppColors.statusMaintenance,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
