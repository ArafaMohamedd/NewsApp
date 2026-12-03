import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'profile_screen.dart';
import 'saved_screen.dart';
import 'screen1.dart';
import 'screen2.dart';
import 'screen4.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index = widget.initialIndex.clamp(0, 3);

  void _select(int index) {
    if (_index == index) return;
    setState(() => _index = index);
  }

  void _openAllNews() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const Screen4()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      Screen1(
        onSearchTap: () => _select(1),
        onSeeAll: _openAllNews,
        onProfileTap: () => _select(3),
      ),
      const Screen2(),
      SavedScreen(onExplore: () => _select(1)),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: ListenableBuilder(
        listenable: FavoritesStore.instance,
        builder: (context, child) => _buildNavigationBar(),
      ),
    );
  }

  Widget _buildNavigationBar() {
    final items = <_NavItemData>[
      const _NavItemData(
        label: 'Home',
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
      ),
      const _NavItemData(
        label: 'Explore',
        icon: Icons.explore_outlined,
        activeIcon: Icons.explore_rounded,
      ),
      const _NavItemData(
        label: 'Saved',
        icon: Icons.bookmark_border_rounded,
        activeIcon: Icons.bookmark_rounded,
      ),
      const _NavItemData(
        label: 'Profile',
        icon: Icons.person_outline_rounded,
        activeIcon: Icons.person_rounded,
      ),
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: const Border(top: BorderSide(color: AppColors.line)),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (int index = 0; index < items.length; index++)
              Expanded(
                child: _NavItem(
                  data: items[index],
                  selected: _index == index,
                  badge: index == 2 ? FavoritesStore.instance.count : 0,
                  onTap: () => _select(index),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItemData {
  const _NavItemData({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.data,
    required this.selected,
    required this.badge,
    required this.onTap,
  });

  final _NavItemData data;
  final bool selected;
  final int badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.accentSoft : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  selected ? data.activeIcon : data.icon,
                  size: 22,
                  color: selected ? AppColors.accent : AppColors.muted,
                ),
                if (badge > 0)
                  Positioned(
                    right: -9,
                    top: -5,
                    child: Container(
                      constraints: const BoxConstraints(minWidth: 15),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white, width: 1.2),
                      ),
                      child: Text(
                        '$badge',
                        textAlign: TextAlign.center,
                        style: AppText.label(
                          8,
                          color: Colors.white,
                          weight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              data.label,
              style: AppText.label(
                9.5,
                color: selected ? AppColors.accent : AppColors.muted,
                weight: selected ? FontWeight.w900 : FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
