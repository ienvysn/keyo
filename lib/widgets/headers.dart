import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

const double _kHeaderHeight = 64;
const double _kHeaderHPadding = 20;
const double _kHeaderTopPadding = 10;
const double _kHeaderBottomPadding = 4;
const double _kHeaderGap = 12;
const double _kLeadingIconSize = 22;
const double _kBellIconSize = 20;
const double _kAvatarSize = 32;

/// A transparent 64px header for the app's root screens.
///
/// Leading key icon, left-aligned title, notification button and avatar.
/// Meant to be placed inside a [SafeArea] on a screen with the app background.
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    this.title = 'Keyo',
    required this.avatarInitials,
    this.onNotificationsTap,
    this.onProfileTap,
  });

  final String title;
  final String avatarInitials;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return _HeaderShell(
      children: [
        const Icon(
          LucideIcons.key_round,
          size: _kLeadingIconSize,
          color: AppColors.textSecondaryOnCard,
        ),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.appHeaderTitle,
          ),
        ),
        _HeaderIconButton(
          icon: LucideIcons.bell,
          iconSize: _kBellIconSize,
          tooltip: 'Notifications',
          onTap: onNotificationsTap,
        ),
        _HeaderAvatar(
          initials: avatarInitials,
          onTap: onProfileTap,
        ),
      ],
    );
  }
}

/// The same header row with a back button and no trailing actions.
class BackHeader extends StatelessWidget {
  const BackHeader({
    super.key,
    required this.title,
    this.onBack,
  });

  final String title;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return _HeaderShell(
      children: [
        _HeaderIconButton(
          icon: LucideIcons.arrow_left,
          iconSize: _kLeadingIconSize,
          tooltip: 'Back',
          onTap: onBack ?? () => Navigator.of(context).maybePop(),
        ),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.backHeaderTitle,
          ),
        ),
      ],
    );
  }
}

class _HeaderShell extends StatelessWidget {
  const _HeaderShell({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _kHeaderHeight,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          _kHeaderHPadding,
          _kHeaderTopPadding,
          _kHeaderHPadding,
          _kHeaderBottomPadding,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) const SizedBox(width: _kHeaderGap),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

/// Small icon with a 48x48 tap target that does not affect layout size.
class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.iconSize,
    required this.tooltip,
    this.onTap,
  });

  final IconData icon;
  final double iconSize;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      tooltip: tooltip,
      icon: Icon(
        icon,
        size: iconSize,
        color: AppColors.textSecondaryOnCard,
      ),
      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: Size.square(iconSize),
        fixedSize: Size.square(iconSize),
        tapTargetSize: MaterialTapTargetSize.padded,
        backgroundColor: AppColors.transparent,
        foregroundColor: AppColors.textSecondaryOnCard,
      ),
    );
  }
}

class _HeaderAvatar extends StatelessWidget {
  const _HeaderAvatar({required this.initials, this.onTap});

  final String initials;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final avatar = Container(
      width: _kAvatarSize,
      height: _kAvatarSize,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.avatarBackground,
        shape: BoxShape.circle,
      ),
      child: Text(initials, style: AppTextStyles.avatarInitials),
    );

    if (onTap == null) return avatar;

    return IconButton(
      onPressed: onTap,
      tooltip: 'Profile',
      icon: avatar,
      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: const Size.square(_kAvatarSize),
        fixedSize: const Size.square(_kAvatarSize),
        tapTargetSize: MaterialTapTargetSize.padded,
        backgroundColor: AppColors.transparent,
      ),
    );
  }
}
