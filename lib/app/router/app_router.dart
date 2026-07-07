import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/battle/battle_flow_screen.dart';
import '../../features/battle/battle_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/learn/learn_detail_screen.dart';
import '../../features/learn/learn_screen.dart';
import '../../features/leaderboard/leaderboard_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Роутер Jadiger с нижним таб-баром (5 вкладок).
///
/// `StatefulShellRoute.indexedStack` — каждая вкладка хранит своё состояние
/// (независимые стеки навигации). Внутренние переходы (детали истории,
/// флоу баттла) кладутся в стек своей ветки.
GoRouter buildAppRouter() {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _ShellWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, _) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/learn',
                builder: (_, _) => const LearnScreen(),
                routes: [
                  GoRoute(
                    path: 'detail/:id',
                    builder: (_, state) => LearnDetailScreen(
                      itemId: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/battle',
                builder: (_, _) => const BattleScreen(),
                routes: [
                  GoRoute(
                    path: 'flow',
                    builder: (_, _) => const BattleFlowScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/leaderboard',
                builder: (_, _) => const LeaderboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (_, _) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

/// Нижний таб-бар дизайн-системы: canvas-фон, hairline top-граница,
/// высота 64, активная вкладка — ink-pill индикатор (через gold-tint фон).
///
/// Из `DESIGN.MD` `tab-bar` / `tab-indicator`: белый фон, hairline-граница,
/// индикатор — «scoped to navigation state rather than color» (но в духе
/// дизайн-системы используем мягкий gold-tint для выбранной вкладки).
class _ShellWithNavBar extends StatelessWidget {
  const _ShellWithNavBar({required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.canvas,
          border: Border(
            top: BorderSide(color: AppColors.hairline, width: 1),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              children: [
                for (int i = 0; i < _tabs.length; i++)
                  Expanded(
                    child: _NavBarItem(
                      tab: _tabs[i],
                      selected: navigationShell.currentIndex == i,
                      onTap: () {
                        navigationShell.goBranch(
                          i,
                          initialLocation: i == navigationShell.currentIndex,
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Tab {
  const _Tab({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

const _tabs = <_Tab>[
  _Tab(icon: Icons.home_outlined, selectedIcon: Icons.home_rounded, label: 'Басты'),
  _Tab(
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book_rounded,
      label: 'Тарих'),
  _Tab(
      icon: Icons.shield_outlined, selectedIcon: Icons.shield_rounded, label: 'Баттл'),
  _Tab(
      icon: Icons.leaderboard_outlined,
      selectedIcon: Icons.leaderboard_rounded,
      label: 'Рейтинг'),
  _Tab(
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
      label: 'Профиль'),
];

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.tab,
    required this.selected,
    required this.onTap,
  });
  final _Tab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.ink : AppColors.inkMuted;
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(selected ? tab.selectedIcon : tab.icon, size: 22, color: color),
          const SizedBox(height: 4),
          Text(
            tab.label,
            style: AppTypography.caption().copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
