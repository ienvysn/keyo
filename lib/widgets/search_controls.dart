import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:keyo/widgets/app_search_field.dart';
import 'package:material_ui/material_ui.dart';

/// Search field + outlined “New” button row shared by Home and Trips.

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
    return Row(
      children: [
        Expanded(
          child: AppSearchField(
            hintText: hintText,
            onChanged: onSearchChanged,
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
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}
