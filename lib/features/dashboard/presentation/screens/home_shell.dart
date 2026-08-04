/// home_shell.dart
///
/// The main scaffold that hosts the 5-tab bottom NavigationBar.
/// Each tab body is a [StatefulShellBranch] in GoRouter, so the navigation
/// state of each branch is independently preserved.

library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/widgets/coming_soon_screen.dart';

/// Destination model for the bottom nav bar.
typedef _NavDest = ({IconData icon, IconData selectedIcon, String label});

const List<_NavDest> _destinations = [
  (
    icon: Icons.people_outline_rounded,
    selectedIcon: Icons.people_rounded,
    label: 'Party',
  ),
  (
    icon: Icons.book_outlined,
    selectedIcon: Icons.book_rounded,
    label: 'Cash Book',
  ),
  (
    icon: Icons.inventory_2_outlined,
    selectedIcon: Icons.inventory_2_rounded,
    label: 'Stock',
  ),
  (
    icon: Icons.bar_chart_rounded,
    selectedIcon: Icons.bar_chart_rounded,
    label: 'Dashboard',
  ),
  (
    icon: Icons.more_horiz_rounded,
    selectedIcon: Icons.more_horiz_rounded,
    label: 'More',
  ),
];

/// Shell widget wrapping [StatefulNavigationShell].
/// Rendered by GoRouter's [ShellRoute].
class HomeShell extends StatelessWidget {
  const HomeShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onTap,
        destinations: _destinations
            .map(
              (d) => NavigationDestination(
                icon: Icon(d.icon),
                selectedIcon: Icon(d.selectedIcon),
                label: d.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

// ── Tab stub screens ─────────────────────────────────────────────────────────

class DashboardTabStub extends StatelessWidget {
  const DashboardTabStub({super.key});
  @override
  Widget build(BuildContext context) => const ComingSoonScreen(
        featureName: 'Dashboard & Reports',
        icon: Icons.bar_chart_rounded,
        phase: 6,
      );
}

class MoreTabStub extends StatelessWidget {
  const MoreTabStub({super.key});
  @override
  Widget build(BuildContext context) => const ComingSoonScreen(
        featureName: 'More Options & Settings',
        icon: Icons.more_horiz_rounded,
        phase: 8,
      );
}
