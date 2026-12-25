import 'dart:math' as math;

import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:keyo/widgets/app_card_surface.dart';
import 'package:material_ui/material_ui.dart';

const double _kChartHeight = 100;
const double _kBarGap = 5;

/// Card with a heading row, revenue amount and a seven-bar weekly chart.
///
/// Bar heights are derived from [bars] relative to the largest value; the
/// last bar is highlighted in blue, the rest are gray.
class WeeklyRevenueCard extends StatelessWidget {
  const WeeklyRevenueCard({
    super.key,
    required this.heading,
    required this.adminLabel,
    required this.amount,
    required this.bars,
  });

  final String heading;
  final String adminLabel;
  final String amount;
  final List<double> bars;

  @override
  Widget build(BuildContext context) {
    final maxValue = bars.fold<double>(0, math.max);

    return AppCardSurface(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(heading, style: AppTextStyles.revenueHeading),
              ),
              Text(adminLabel, style: AppTextStyles.revenueAdmin),
            ],
          ),
          const SizedBox(height: 4),
          Text(amount, style: AppTextStyles.revenueAmount),
          const SizedBox(height: 14),
          SizedBox(
            height: _kChartHeight,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < bars.length; i++) ...[
                  if (i > 0) const SizedBox(width: _kBarGap),
                  Expanded(
                    child: Container(
                      height: maxValue <= 0
                          ? 0
                          : (bars[i] / maxValue) * _kChartHeight,
                      decoration: BoxDecoration(
                        color: i == bars.length - 1
                            ? AppColors.primary
                            : AppColors.chartBar,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
