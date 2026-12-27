import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

const double _kPillHeight = 28;
const double _kPillTapPadding = 6;


class FilterPillRow extends StatelessWidget {
  const FilterPillRow({
    super.key,
    required this.filters,
    required this.selected,
    required this.onSelected,
    this.pillHorizontalPadding = 14,
  });

  final List<String> filters;
  final String selected;
  final ValueChanged<String> onSelected;
  final double pillHorizontalPadding;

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
              horizontalPadding: pillHorizontalPadding,
              onTap: () => onSelected(filters[i]),
            ),
          ],
        ],
      ),
    );
  }
}

/// Single-select filter pill.
///
/// Visual pill: minimum 28 high, configurable horizontal padding (default
/// 14), stadium shape.
/// Tap area: 40 high (6 above and below the visual pill) without changing
/// the visual gap between pills. Unselected uses the page color, selected
/// uses `#292929`.
class FilterPill extends StatelessWidget {
  const FilterPill({
    super.key,
    required this.label,
    required this.selected,
    this.horizontalPadding = 14,
    this.onTap,
  });

  final String label;
  final bool selected;
  final double horizontalPadding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: _kPillTapPadding),
            child: DecoratedBox(
              decoration: ShapeDecoration(
                color: selected ? AppColors.filterSelected : AppColors.background,
                shape: const StadiumBorder(),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: _kPillHeight),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Center(
                    widthFactor: 1,
                    child: Text(
                      label,
                      style: AppTextStyles.filterLabel.copyWith(
                        color: selected
                            ? AppColors.textPrimary
                            : AppColors.textSecondaryOnCard,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
