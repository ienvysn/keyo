import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';


class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.hintText,
    this.onChanged,
  });

  final String hintText;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(11);

    return SizedBox(
      width: double.infinity,
      height: 40,
      child: TextField(
        onChanged: onChanged,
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
            padding: EdgeInsets.only(left: 12, right: 6),
            child: Icon(
              LucideIcons.search,
              size: 14,
              color: AppColors.controlIcon,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 32,
            minHeight: 40,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: const BorderSide(color: AppColors.primary),
          ),
          border: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: const BorderSide(color: AppColors.border),
          ),
        ),
      ),
    );
  }
}
