import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/widgets/filter_pill.dart';
import 'package:keyo/widgets/info_cards.dart';
import 'package:keyo/widgets/search_controls.dart';
import 'package:keyo/widgets/status_legend.dart';
import 'package:material_ui/material_ui.dart';

class TripsPage extends StatefulWidget {
  const TripsPage({super.key});

  @override
  State<TripsPage> createState() => _TripsPageState();
}

class _TripsPageState extends State<TripsPage> {
  static const List<String> _filters = [
    'All',
    'Booked',
    'Ongoing',
    'Completed',
  ];

  static const List<StatusLegendItem> _legend = [
    StatusLegendItem(color: AppColors.statusOverdue, label: 'Overdue'),
    StatusLegendItem(color: AppColors.statusOngoing, label: 'Ongoing'),
    StatusLegendItem(color: AppColors.statusBooked, label: 'Booked'),
    StatusLegendItem(color: AppColors.statusCompleted, label: 'Completed'),
    StatusLegendItem(color: AppColors.statusCancelled, label: 'Cancelled'),
  ];

  static const List<_TripData> _trips = [
    _TripData(
      reference: 'TRP-0042',
      plate: 'BA 03 AB 1234',
      extraCount: 2,
      contact: 'Aarav Mehta',
      dates: '12–16 Dec 2026',
      statusColor: AppColors.statusOverdue,
    ),
    _TripData(
      reference: 'TRP-0043',
      plate: 'BA 05 CD 7788',
      extraCount: 1,
      contact: 'Neha BApoor',
      dates: '25–27 Dec 2026',
      statusColor: AppColors.statusOngoing,
    ),
    _TripData(
      reference: 'TRP-0044',
      plate: 'BA 07 GH 5540',
      contact: 'Sneha Malla',
      dates: '26–28 Dec 2026',
      statusColor: AppColors.statusBooked,
    ),
    _TripData(
      reference: 'TRP-0045',
      plate: 'BA 09 AA 2210',
      extraCount: 3,
      contact: 'Arjun Mali',
      dates: '20–24 Dec 2026',
      statusColor: AppColors.statusCompleted,
    ),
    _TripData(
      reference: 'TRP-0046',
      plate: 'BA 02 IJ 3319',
      contact: 'Subham Rai',
      dates: '18–19 Dec 2026',
      statusColor: AppColors.statusCancelled,
    ),
  ];

  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
          child: Column(
            children: [
              SearchControls(
                hintText: 'Search by ref or plate.',
                buttonLabel: 'New',
                buttonMinWidth: 83,
                onNewTap: () {},
              ),
              const SizedBox(height: 12),
              _FilterPills(
                filters: _filters,
                selected: _selectedFilter,
                onSelected: (filter) {
                  setState(() => _selectedFilter = filter);
                },
              ),
              const SizedBox(height: 12),
              const StatusLegendPanel(items: _legend),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
            itemCount: _trips.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final trip = _trips[index];
              return TripCard(
                reference: trip.reference,
                plate: trip.plate,
                contact: trip.contact,
                dates: trip.dates,
                extraCount: trip.extraCount,
                stripColor: trip.statusColor,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FilterPills extends StatelessWidget {
  const _FilterPills({
    required this.filters,
    required this.selected,
    required this.onSelected,
  });

  final List<String> filters;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < filters.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            FilterPill(
              label: filters[i],
              selected: filters[i] == selected,
              onTap: () => onSelected(filters[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _TripData {
  const _TripData({
    required this.reference,
    required this.plate,
    required this.contact,
    required this.dates,
    required this.statusColor,
    this.extraCount = 0,
  });

  final String reference;
  final String plate;
  final int extraCount;
  final String contact;
  final String dates;
  final Color statusColor;
}
