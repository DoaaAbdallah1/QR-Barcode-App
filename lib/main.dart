import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'controllers/app_controller.dart';
import 'controllers/history_controller.dart';
import 'core/localization/gen/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AppController()..load()),
      ChangeNotifierProvider(create: (_) => HistoryController()..load()),
    ],
    child: const QrApp(),
  ));
}

class QrApp extends StatelessWidget {
  const QrApp({super.key});
  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppController>();
    final lang = app.effectiveLang();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (c) => AppLocalizations.of(c).appName,
      locale: app.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate, GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.build(Brightness.light, lang, app.style),
      darkTheme: AppTheme.build(Brightness.dark, lang, app.style),
      themeMode: app.themeMode,
      home: const HomeScreen(),
    );
  }
}
