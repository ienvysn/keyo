import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/widgets/activity_panel.dart';
import 'package:keyo/widgets/metric_tile.dart';
import 'package:keyo/widgets/search_controls.dart';
import 'package:keyo/widgets/status_legend.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<List<_MetricData>> _metricRows = [
    [
      _MetricData(label: 'Total vehicles', count: '12'),
      _MetricData(
        label: 'Available',
        count: '4',
        countColor: AppColors.statusAvailable,
      ),
    ],
    [
      _MetricData(
        label: 'Rented / out',
        count: '7',
        countColor: AppColors.primary,
      ),
      _MetricData(
        label: 'In maintenance',
        count: '1',
        countColor: AppColors.statusMaintenance,
      ),
    ],
  ];

  static const List<_ActivitySection> _sections = [
    _ActivitySection(
      heading: 'Due back today',
      legend: [
        StatusLegendItem(color: AppColors.statusOverdue, label: 'Overdue'),
        StatusLegendItem(color: AppColors.statusToday, label: 'Today'),
        StatusLegendItem(color: AppColors.statusSoon, label: 'Soon'),
      ],
      entries: [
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
      ],
    ),
    _ActivitySection(
      heading: 'Pickups today',
      entries: [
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
      ],
    ),
    _ActivitySection(
      heading: 'Due soon',
      entries: [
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
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
      itemCount: 1 + _sections.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index == 0) {
          return const Column(
            children: [
              SearchControls(
                hintText: 'Search vehicles, trips...',
                buttonLabel: 'New trip',
              ),
              SizedBox(height: 12),
              _FleetSummary(),
            ],
          );
        }
        final section = _sections[index - 1];
        return ActivityPanel(
          heading: section.heading,
          legend: section.legend,
          entries: section.entries,
        );
      },
    );
  }
}

class _FleetSummary extends StatelessWidget {
  const _FleetSummary();

  MetricTile _tile(_MetricData data) => MetricTile(
        label: data.label,
        count: data.count,
        countColor: data.countColor,
      );

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: HomePage._metricRows.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final row = HomePage._metricRows[index];
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _tile(row[0])),
              const SizedBox(width: 10),
              Expanded(child: _tile(row[1])),
            ],
          ),
        );
      },
    );
  }
}

class _MetricData {
  const _MetricData({
    required this.label,
    required this.count,
    this.countColor = AppColors.textPrimary,
  });

  final String label;
  final String count;
  final Color countColor;
}

class _ActivitySection {
  const _ActivitySection({
    required this.heading,
    required this.entries,
    this.legend = const [],
  });

  final String heading;
  final List<StatusLegendItem> legend;
  final List<ActivityEntry> entries;
}
