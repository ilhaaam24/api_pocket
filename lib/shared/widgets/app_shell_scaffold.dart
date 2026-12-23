import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import 'app_svg_icon.dart';

class AppShellScaffold extends StatelessWidget {
  const AppShellScaffold({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  static const _tabs = <_NavTabItem>[
    _NavTabItem(
      keyName: 'nav_tab_home',
      label: 'Home',
      icon: AppSvgAssets.navHome,
      selectedIcon: AppSvgAssets.navHomeFilled,
    ),
    _NavTabItem(
      keyName: 'nav_tab_collections',
      label: 'Collections',
      icon: AppSvgAssets.navCollections,
      selectedIcon: AppSvgAssets.navCollectionsFilled,
    ),
    _NavTabItem(
      keyName: 'nav_tab_history',
      label: 'History',
      icon: AppSvgAssets.navHistory,
      selectedIcon: AppSvgAssets.navHistoryFilled,
    ),
    _NavTabItem(
      keyName: 'nav_tab_settings',
      label: 'Settings',
      icon: AppSvgAssets.navSettings,
      selectedIcon: AppSvgAssets.navSettingsFilled,
    ),
  ];

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 0, 20, 14),
        child: Center(
          heightFactor: 1,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(36),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.07),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(_tabs.length, (index) {
                final tab = _tabs[index];
                final isSelected = navigationShell.currentIndex == index;

                return Tooltip(
                  message: tab.label,
                  child: Semantics(
                    button: true,
                    selected: isSelected,
                    label: tab.label,
                    child: InkWell(
                      key: Key(tab.keyName),
                      borderRadius: BorderRadius.circular(28),
                      onTap: () => _onDestinationSelected(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOutCubic,
                        padding: EdgeInsets.symmetric(
                          horizontal: isSelected ? 18 : 14,
                          vertical: 11,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? colors.primary
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppSvgIcon(
                              isSelected ? tab.selectedIcon : tab.icon,
                              size: 20,
                              color: isSelected
                                  ? colors.onPrimary
                                  : colors.textMuted,
                            ),
                            if (isSelected) ...[
                              const SizedBox(width: 8),
                              Text(
                                tab.label,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: colors.onPrimary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTabItem {
  const _NavTabItem({
    required this.keyName,
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String keyName;
  final String label;
  final String icon;
  final String selectedIcon;
}
