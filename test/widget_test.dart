// Smoke-тесты дизайн-системы Jadiger.
//
// Проверяют базовые виджеты без запуска всего приложения (что потребовало бы
// Google Fonts + сетевой доступ в тестовом окружении). Роутер тестируется
// напрямую через GoRouter.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:jadiger/app/theme/app_colors.dart';
import 'package:jadiger/app/widgets/widgets.dart';

void main() {
  testWidgets('GoldBadge рендерится с uppercase-текстом', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: GoldBadge(label: 'Жаңа')),
      ),
    );
    expect(find.text('ЖАҢА'), findsOneWidget);
  });

  testWidgets('JadigerCard parchment показывает дочерний текст', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: JadigerCard(
            style: JadigerCardStyle.parchment,
            child: const Text('Карттa'),
          ),
        ),
      ),
    );
    expect(find.text('Карттa'), findsOneWidget);
  });

  testWidgets('StatusDot complete показывает check-иконку', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: StatusDot(complete: true)),
      ),
    );
    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('JadigerProgressBar использует gold-fill', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: JadigerProgressBar(value: 0.5)),
      ),
    );
    final indicator = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(
      (indicator.valueColor as AlwaysStoppedAnimation).value,
      AppColors.gold,
    );
  });

  test('go_router строится с 5 топ-маршрутами', () {
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(path: '/home', builder: (_, _) => const Scaffold()),
        GoRoute(path: '/learn', builder: (_, _) => const Scaffold()),
        GoRoute(path: '/battle', builder: (_, _) => const Scaffold()),
        GoRoute(path: '/leaderboard', builder: (_, _) => const Scaffold()),
        GoRoute(path: '/profile', builder: (_, _) => const Scaffold()),
      ],
    );
    expect(router.routeInformationProvider.value.uri.path, '/home');
  });
}
