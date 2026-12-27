import 'package:material_ui/material_ui.dart';

/// Centralized color palette for the entire app.
class AppColors {
  AppColors._();

  // Backgrounds & surfaces
  static const Color background = Color(0xFF131313);
  static const Color surface = Color(0xFF222222);
  static const Color inputFill = Color(0xFF1B1B1B);

  // Brand / primary
  static const Color primary = Color(0xFF68A4EC);
  static const Color primaryLight = Color(0xFF6BA6F5);
  static const Color onPrimary = Color(0xFF101C2D);

  // Dashboard metrics & statuses
  static const Color statusAvailable = Color(0xFF19A329);
  static const Color statusMaintenance = Color(0xFFE1A000);
  static const Color statusPickup = Color(0xFFBBBBBF);
  static const Color statusBooked = statusPickup;
  static const Color statusSoon = Color(0xFFE8BC5C);
  static const Color statusOverdue = errorSoft;
  static const Color statusToday = vehicleStrip;
  static const Color statusOngoing = vehicleStrip;
  static const Color statusCompleted = Color(0xFF70CD91);
  static const Color statusCancelled = Color(0xFFFFB020);
  static const Color chartBar = Color(0xFF454545);

  // Vehicle status strips
  static const Color vehicleAvailable = statusCompleted;
  static const Color vehicleRented = vehicleStrip;
  static const Color vehicleMaintenance = statusSoon;

  // Filters
  static const Color filterSelected = Color(0xFF292929);

  // Text
  static const Color textPrimary = Color(0xFFDEDEDE);
  static const Color textSecondary = Color(0xFFA5A5A5);
  static const Color textSecondaryOnCard = Color(0xFF999999);
  static const Color textSecondaryMuted = Color(0xFF757575);
  static const Color textSecondar2 = Color(0xFFB1B1B1);
  static const Color textMuted = Color(0xFFABABAB);
  static const Color textDismiss = Color(0xFFD3D3D3);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Borders
  static const Color border = Color(0xFF2B2B2B);
  static const Color outline = Color(0xFF414141);
  static const Color controlIcon = Color(0xFFB8BAC2);
  static const Color borderSnackbar = Color(0xFF3B3B3B);
  static const Color inputBorder = Color(0x003A3A3A);

  // Cards
  static const Color cardSurface = Color(0xFF1B1B1B);
  static const Color vehicleStrip = Color(0xFF81B4F0);
  static const Color tripStrip = Color(0xFFF38A83);

  // Avatar
  static const Color avatarBackground = Color(0xFF102547);

  // States
  static const Color inactive = Color(0xFF999999);
  static const Color inactivePill = Color(0xFF4A4A4A);
  static const Color success = Color(0xFF90D8AD);
  static const Color error = Color(0xFFF87171);
  static const Color errorSoft = Color(0xFFF38A83);

  // Effects
  static const Color transparent = Color(0x00000000);
  static const Color black = Color(0xFF000000);
}
