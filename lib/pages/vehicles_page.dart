import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/widgets/app_search_field.dart';
import 'package:keyo/widgets/filter_pill.dart';
import 'package:keyo/widgets/info_cards.dart';
import 'package:material_ui/material_ui.dart';

class VehiclesPage extends StatefulWidget {
  const VehiclesPage({super.key});

  @override
  State<VehiclesPage> createState() => _VehiclesPageState();
}

class _VehiclesPageState extends State<VehiclesPage> {
  static const List<String> _filters = [
    'All',
    'Available',
    'Rented',
    'In maintenance',
  ];

  static const List<_VehicleData> _vehicles = [
    _VehicleData(
      plate: 'KA 03 AB 1234',
      model: 'Hyundai i20',
      usage: 'Personal',
      rate: 'Rs. 1,200/day',
      statusColor: AppColors.vehicleAvailable,
    ),
    _VehicleData(
      plate: 'KA 05 CD 7788',
      model: 'Maruti Swift',
      usage: 'Rental',
      rate: 'Rs. 1,000/day',
      statusColor: AppColors.vehicleRented,
    ),
    _VehicleData(
      plate: 'KA 07 GH 5540',
      model: 'Tata Nexon',
      usage: 'Company',
      rate: 'Rs. 1,500/day',
      statusColor: AppColors.vehicleMaintenance,
    ),
    _VehicleData(
      plate: 'KA 09 KL 2210',
      model: 'Mahindra XUV300',
      usage: 'Personal',
      rate: 'Rs. 1,400/day',
      statusColor: AppColors.vehicleAvailable,
    ),
    _VehicleData(
      plate: 'KA 02 IJ 3319',
      model: 'Toyota Innova Crysta',
      usage: 'Dispatch',
      statusColor: AppColors.vehicleRented,
    ),
    _VehicleData(
      plate: 'KA 01 EF 9021',
      model: 'Honda City',
      usage: 'Rental',
      rate: 'Rs. 1,300/day',
      statusColor: AppColors.vehicleRented,
    ),
    _VehicleData(
      plate: 'KA 04 MN 6672',
      model: 'Kia Seltos',
      usage: 'Dispatch',
      statusColor: AppColors.vehicleRented,
    ),
  ];

  String _selectedFilter = 'All';

  List<_VehicleData> get _visibleVehicles {
    final statusColor = switch (_selectedFilter) {
      'Available' => AppColors.vehicleAvailable,
      'Rented' => AppColors.vehicleRented,
      'In maintenance' => AppColors.vehicleMaintenance,
      _ => null,
    };
    if (statusColor == null) return _vehicles;
    return _vehicles
        .where((vehicle) => vehicle.statusColor == statusColor)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
          child: Column(
            children: [
              const AppSearchField(hintText: 'Search by plate number'),
              const SizedBox(height: 12),
              FilterPillRow(
                filters: _filters,
                selected: _selectedFilter,
                pillHorizontalPadding: 12,
                onSelected: (filter) {
                  setState(() => _selectedFilter = filter);
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
            itemCount: _visibleVehicles.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final vehicle = _visibleVehicles[index];
              return VehicleCard(
                plate: vehicle.plate,
                model: vehicle.model,
                usage: vehicle.usage,
                rate: vehicle.rate,
                stripColor: vehicle.statusColor,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _VehicleData {
  const _VehicleData({
    required this.plate,
    required this.model,
    required this.usage,
    required this.statusColor,
    this.rate = '',
  });

  final String plate;
  final String model;
  final String usage;
  final String rate;
  final Color statusColor;
}
