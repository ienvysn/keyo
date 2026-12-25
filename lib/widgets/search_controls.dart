import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Search field + outlined “New” button row shared by Home and Trips.
///
/// Both controls are 40 high with a 12 gap; the search field fills the
/// remaining width. Radii: 11 for the search field, 10 for the button.
class SearchControls extends StatelessWidget {
  const SearchControls({
    super.key,
    required this.hintText,
    required this.buttonLabel,
    this.buttonMinWidth = 108,
    this.onNewTap,
    this.onSearchChanged,
  });

  final String hintText;
  final String buttonLabel;
  final double buttonMinWidth;
  final VoidCallback? onNewTap;
  final ValueChanged<String>? onSearchChanged;

  @override
  Widget build(BuildContext context) {
    final searchRadius = BorderRadius.circular(11);
    final buttonRadius = BorderRadius.circular(10);

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 40,
            child: TextField(
              onChanged: onSearchChanged,
              style: AppTextStyles.searchInput,
              cursorColor: AppColors.primary,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTextStyles.searchPlaceholder,
                filled: true,
                fillColor: AppColors.cardSurface,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(left: 12, right: 10),
                  child: Icon(
                    LucideIcons.search,
                    size: 16,
                    color: AppColors.controlIcon,
                  ),
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 38,
                  minHeight: 40,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: searchRadius,
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: searchRadius,
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
                border: OutlineInputBorder(
                  borderRadius: searchRadius,
                  borderSide: const BorderSide(color: AppColors.border),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        OutlinedButton.icon(
          onPressed: onNewTap ?? () {},
          icon: const Icon(
            LucideIcons.plus,
            size: 16,
            color: AppColors.textPrimary,
          ),
          label: Text(buttonLabel, style: AppTextStyles.newTripButton),
          style: OutlinedButton.styleFrom(
            minimumSize: Size(buttonMinWidth, 40),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            backgroundColor: AppColors.transparent,
            foregroundColor: AppColors.textPrimary,
            side: const BorderSide(color: AppColors.outline),
            shape: RoundedRectangleBorder(borderRadius: buttonRadius),
          ),
        ),
      ],
    );
  }
}
