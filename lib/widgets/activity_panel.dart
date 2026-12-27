import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:keyo/widgets/app_card_surface.dart';
import 'package:keyo/widgets/status_legend.dart';
import 'package:keyo/widgets/vehicle_activity_row.dart';
import 'package:material_ui/material_ui.dart';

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
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: entries.length,
              separatorBuilder: (_, _) => const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.border,
              ),
              itemBuilder: (context, index) => VehicleActivityRow(
                plate: entries[index].plate,
                detail: entries[index].detail,
                statusColor: entries[index].statusColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
