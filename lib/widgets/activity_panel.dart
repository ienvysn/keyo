import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:keyo/widgets/app_card_surface.dart';
import 'package:keyo/widgets/status_legend.dart';
import 'package:keyo/widgets/vehicle_activity_row.dart';
import 'package:material_ui/material_ui.dart';

/// Data for one [VehicleActivityRow] inside an [ActivityPanel].
class ActivityEntry {
  const ActivityEntry({
    required this.plate,
    required this.detail,
    required this.statusColor,
  });

  final String plate;
  final String detail;
  final Color statusColor;
}

/// Full-width card with a heading, optional status legend and a list of
/// activity rows separated by dividers (no divider after the last row).
class ActivityPanel extends StatelessWidget {
  const ActivityPanel({
    super.key,
    required this.heading,
    required this.entries,
    this.legend = const [],
  });

  final String heading;
  final List<ActivityEntry> entries;
  final List<StatusLegendItem> legend;

  @override
  Widget build(BuildContext context) {
    return AppCardSurface(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(heading, style: AppTextStyles.activityHeading),
          if (legend.isNotEmpty) ...[
            const SizedBox(height: 14),
            StatusLegend(items: legend),
          ],
          if (entries.isNotEmpty) ...[
            const SizedBox(height: 14),
            for (var i = 0; i < entries.length; i++) ...[
              if (i > 0)
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.border,
                ),
              VehicleActivityRow(
                plate: entries[i].plate,
                detail: entries[i].detail,
                statusColor: entries[i].statusColor,
              ),
            ],
          ],
        ],
      ),
    );
  }
}
