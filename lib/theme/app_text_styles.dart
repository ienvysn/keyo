import 'package:keyo/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Inter 400 text styles for the reusable header and card widgets.
///
/// Every style sets `inherit: false` so Material's default text theme
/// (line heights and letter spacing) cannot leak into the design.
class AppTextStyles {
  AppTextStyles._();

  static const TextStyle appHeaderTitle = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 16,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle backHeaderTitle = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 18,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle avatarInitials = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 11,
    letterSpacing: 0,
    color: AppColors.primary,
  );

  static const TextStyle cardTitle = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.4,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle vehicleSubtitle = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.4,
    letterSpacing: 0,
    color: AppColors.textSecondaryOnCard,
  );

  static const TextStyle tripSubtitle = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    letterSpacing: 0,
    color: AppColors.textSecondaryOnCard,
  );

  static const TextStyle searchInput = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 24 / 12,
    letterSpacing: 0,
    textBaseline: TextBaseline.alphabetic,
    color: AppColors.textPrimary,
  );

  static const TextStyle searchPlaceholder = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 24 / 12,
    letterSpacing: 0,
    color: AppColors.textSecondaryMuted,
  );

  static const TextStyle newTripButton = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w600,
    fontSize: 14,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle metricLabel = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 11,
    letterSpacing: 0,
    color: AppColors.textSecondaryOnCard,
  );

  static const TextStyle metricCount = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 26,
    height: 1.1,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle filterLabel = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    letterSpacing: 0,
    color: AppColors.textSecondaryOnCard,
  );

  static const TextStyle legendLabel = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 11,
    letterSpacing: 0,
    color: AppColors.textSecondaryOnCard,
  );

  static const TextStyle activityHeading = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 15,
    height: 1.4,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle activityTitle = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.4,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle activityDetail = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.4,
    letterSpacing: 0,
    color: AppColors.textSecondaryOnCard,
  );

  static const TextStyle revenueHeading = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 15,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle revenueAdmin = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 11,
    letterSpacing: 0,
    color: AppColors.textSecondaryOnCard,
  );

  static const TextStyle bottomNavLabel = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 10,
    letterSpacing: 0,
    color: AppColors.textSecondaryOnCard,
  );

  static const TextStyle revenueAmount = TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 26,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );
}
