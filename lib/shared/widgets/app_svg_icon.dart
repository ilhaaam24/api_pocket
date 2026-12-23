import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

abstract final class AppSvgAssets {
  static const String logo = 'assets/icons/ap_logo.svg';
  static const String logoBrand = 'assets/icons/ap_logo_brand.svg';
  static const String logoMark = 'assets/icons/ap_logo_mark.svg';

  static const String navHome = 'assets/icons/nav_home.svg';
  static const String navHomeFilled = 'assets/icons/nav_home_filled.svg';
  static const String navCollections = 'assets/icons/nav_collections.svg';
  static const String navCollectionsFilled =
      'assets/icons/nav_collections_filled.svg';
  static const String navHistory = 'assets/icons/nav_history.svg';
  static const String navHistoryFilled = 'assets/icons/nav_history_filled.svg';
  static const String navSettings = 'assets/icons/nav_settings.svg';
  static const String navSettingsFilled =
      'assets/icons/nav_settings_filled.svg';

  static const String newRequest = 'assets/icons/action_new_request.svg';
  static const String environments = 'assets/icons/action_environments.svg';
  static const String search = 'assets/icons/action_search.svg';
  static const String filter = 'assets/icons/action_filter.svg';
  static const String send = 'assets/icons/action_send.svg';
  static const String save = 'assets/icons/action_save.svg';
  static const String copy = 'assets/icons/action_copy.svg';
  static const String themeSun = 'assets/icons/action_theme_sun.svg';
  static const String themeMoon = 'assets/icons/action_theme_moon.svg';
  static const String importExport = 'assets/icons/action_import_export.svg';

  static const String shield = 'assets/icons/status_shield.svg';
  static const String checkCircle = 'assets/icons/status_check_circle.svg';
  static const String emptyWorkspace = 'assets/icons/empty_workspace.svg';
}

class AppSvgIcon extends StatelessWidget {
  const AppSvgIcon(this.assetPath, {super.key, this.size = 20, this.color});

  final String assetPath;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? IconTheme.of(context).color;
    return SvgPicture.asset(
      assetPath,
      width: size,
      height: size,
      colorFilter: effectiveColor == null
          ? null
          : ColorFilter.mode(effectiveColor, BlendMode.srcIn),
    );
  }
}
