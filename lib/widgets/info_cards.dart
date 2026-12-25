import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:keyo/widgets/app_card_surface.dart';
import 'package:material_ui/material_ui.dart';

const double _kCardPadding = 14;
const double _kCardGap = 6;
const double _kStripWidth = 4;
const double _kTripStripHeight = 41;
const double _kTripStripGap = 12;

/// Vehicle summary card with a blue strip running the full card height.
///
/// Title = plate number, subtitle = model, usage and rate on one line.
/// Height is content driven; long or scaled text wraps and grows the card.
class VehicleCard extends StatelessWidget {
  const VehicleCard({
    super.key,
    required this.plate,
    required this.model,
    this.usage = '',
    this.rate = '',
  });

  final String plate;
  final String model;
  final String usage;
  final String rate;

  String get _subtitle => [model, usage, rate]
      .where((part) => part.trim().isNotEmpty)
      .join('  ·  ');

  @override
  Widget build(BuildContext context) {
    return AppCardSurface(
      child: Stack(
        children: [
          const Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: _kStripWidth,
            child: ColoredBox(color: AppColors.vehicleStrip),
          ),
          Padding(
            padding: const EdgeInsets.all(_kCardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(plate, style: AppTextStyles.cardTitle),
                const SizedBox(height: _kCardGap),
                Text(_subtitle, style: AppTextStyles.vehicleSubtitle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Trip summary card with a coral strip inset by the card padding.
///
/// Line 1 = trip reference and plate, line 2 = contact and dates.
/// Height is content driven; long or scaled text wraps and grows the card.
class TripCard extends StatelessWidget {
  const TripCard({
    super.key,
    required this.reference,
    required this.plate,
    required this.contact,
    required this.dates,
    this.extraCount = 0,
    this.stripColor = AppColors.tripStrip,
  });

  final String reference;
  final String plate;
  final String contact;
  final String dates;

  /// Extra vehicles in this trip, shown as “+2” after the plate.
  final int extraCount;

  /// Status color for the inset strip; defaults to the coral trip strip.
  final Color stripColor;

  String get _firstLine {
    final suffix = extraCount > 0 ? '  +$extraCount' : '';
    return '$reference  ·  $plate$suffix';
  }

  @override
  Widget build(BuildContext context) {
    return AppCardSurface(
      child: Padding(
        padding: const EdgeInsets.all(_kCardPadding),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: _kStripWidth,
              height: _kTripStripHeight,
              child: ColoredBox(color: stripColor),
            ),
            const SizedBox(width: _kTripStripGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _firstLine,
                    style: AppTextStyles.cardTitle,
                  ),
                  const SizedBox(height: _kCardGap),
                  Text(
                    '$contact  ·  $dates',
                    style: AppTextStyles.tripSubtitle,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
