import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app/router/app_router.dart';
import 'app/theme/app_theme.dart';

/// Jadiger — Алтын Орда тарихына арналған EdTech қосымшасы.
///
/// Тарихты ойын, дауыс және жасанды интеллект арқылы жаңғырту.
/// Кросс-платформалы Flutter қосымша (iOS + Android).
void main() {
  runApp(const JadigerApp());
}

class JadigerApp extends StatelessWidget {
  const JadigerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Jadiger',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: buildAppRouter(),
      // Қазақ тілі — негізгі локаль.
      locale: const Locale('kk'),
      supportedLocales: const [Locale('kk'), Locale('ru'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
