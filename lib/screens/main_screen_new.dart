import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../generated/l10n/app_localizations.dart';
import '../design_system/app_theme.dart';
import 'home/home_screen_new.dart';
import 'library/library_screen_new.dart';
import 'favorites/favorites_screen_new.dart';
import 'stats/stats_screen_new.dart';
import 'settings/settings_screen_new.dart';

class MainScreenNew extends StatefulWidget {
  const MainScreenNew({super.key});

  @override
  State<MainScreenNew> createState() => _MainScreenNewState();
}

class _MainScreenNewState extends State<MainScreenNew> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreenNew(),
    LibraryScreenNew(),
    FavoritesScreenNew(),
    StatsScreenNew(),
    SettingsScreenNew(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurface : AppTheme.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.space8,
              vertical: AppTheme.space8,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  iconOutlined: Icons.home_outlined,
                  label: l10n.home,
                  isSelected: _currentIndex == 0,
                  onTap: () => _onTabTapped(0),
                  isDark: isDark,
                ),
                _NavItem(
                  icon: Icons.library_books_rounded,
                  iconOutlined: Icons.library_books_outlined,
                  label: l10n.library,
                  isSelected: _currentIndex == 1,
                  onTap: () => _onTabTapped(1),
                  isDark: isDark,
                ),
                _NavItem(
                  icon: Icons.favorite_rounded,
                  iconOutlined: Icons.favorite_border_rounded,
                  label: l10n.favorites,
                  isSelected: _currentIndex == 2,
                  onTap: () => _onTabTapped(2),
                  isDark: isDark,
                ),
                _NavItem(
                  icon: Icons.bar_chart_rounded,
                  iconOutlined: Icons.bar_chart_outlined,
                  label: l10n.stats,
                  isSelected: _currentIndex == 3,
                  onTap: () => _onTabTapped(3),
                  isDark: isDark,
                ),
                _NavItem(
                  icon: Icons.settings_rounded,
                  iconOutlined: Icons.settings_outlined,
                  label: l10n.settings,
                  isSelected: _currentIndex == 4,
                  onTap: () => _onTabTapped(4),
                  isDark: isDark,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onTabTapped(int index) {
    if (_currentIndex != index) {
      HapticFeedback.lightImpact();
      setState(() => _currentIndex = index);
    }
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData iconOutlined;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDark;

  const _NavItem({
    required this.icon,
    required this.iconOutlined,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: AppTheme.durationFast,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? AppTheme.space16 : AppTheme.space12,
          vertical: AppTheme.space8,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? primaryColor.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? icon : iconOutlined,
              size: 24,
              color: isSelected
                  ? primaryColor
                  : (isDark ? AppTheme.warmGray500 : AppTheme.warmGray400),
            ),
            if (isSelected) ...[
              const SizedBox(width: AppTheme.space8),
              Text(
                label,
                style: AppTheme.labelSmall.copyWith(
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
