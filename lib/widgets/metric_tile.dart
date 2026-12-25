import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Dashboard summary tile: small label above a large colored count.
///
/// Width and height come from the parent; long labels wrap instead of
/// clipping, so tiles grow with text scale.
class MetricTile extends StatelessWidget {
  const MetricTile({
    super.key,
    required this.label,
    required this.count,
    this.countColor = AppColors.textPrimary,
  });

  final String label;
  final String count;
  final Color countColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: AppTextStyles.metricLabel),
          const SizedBox(height: 2),
          Text(
            count,
            style: AppTextStyles.metricCount.copyWith(color: countColor),
          ),
        ],
      ),
    );
  }
}
