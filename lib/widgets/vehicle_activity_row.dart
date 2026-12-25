import 'package:keyo/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// A single activity line inside an [ActivityPanel]: a slim status strip on the
/// left and two lines of text (plate number above the supporting detail).
///
/// Has no card border or radius of its own; the parent panel supplies those
/// and places dividers between rows.
class VehicleActivityRow extends StatelessWidget {
  const VehicleActivityRow({
    super.key,
    required this.plate,
    required this.detail,
    required this.statusColor,
  });

  final String plate;
  final String detail;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 9, bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 38,
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(plate, style: AppTextStyles.activityTitle),
                const SizedBox(height: 1),
                Text(detail, style: AppTextStyles.activityDetail),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
