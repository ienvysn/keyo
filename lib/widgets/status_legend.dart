import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// One swatch + label item inside a [StatusLegend].
class StatusLegendItem {
  const StatusLegendItem({required this.color, required this.label});

  final Color color;
  final String label;
}

/// A Wrap of 10×10 rounded swatches with labels.
///
/// 6 between swatch and label, 12 between items, 8 between wrapped lines.
class StatusLegend extends StatelessWidget {
  const StatusLegend({super.key, required this.items});

  final List<StatusLegendItem> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        for (final item in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: item.color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 6),
              Text(item.label, style: AppTextStyles.legendLabel),
            ],
          ),
      ],
    );
  }
}

/// Rounded panel that holds a [StatusLegend].
///
/// Card fill, standard border, 12 corner radius, 12 horizontal / 8 vertical
/// padding.
class StatusLegendPanel extends StatelessWidget {
  const StatusLegendPanel({super.key, required this.items});

  final List<StatusLegendItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: StatusLegend(items: items),
    );
  }
}
