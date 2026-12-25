import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

const double _kPillHeight = 28;
const double _kPillTapPadding = 6;

/// Single-select filter pill.
///
/// Visual pill: minimum 28 high, 14 horizontal padding, stadium shape.
/// Tap area: 40 high (6 above and below the visual pill) without changing
/// the visual gap between pills. Unselected uses the page color, selected
/// uses `#292929`.
class FilterPill extends StatelessWidget {
  const FilterPill({
    super.key,
    required this.label,
    required this.selected,
    this.onTap,
  });

  final String label;
  final bool selected;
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
                  padding: const EdgeInsets.symmetric(horizontal: 14),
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
