import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ThemeStyle { emerald, mono }

/// Theme mode + locale, persisted locally.
class AppController extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.system;
  ThemeStyle style = ThemeStyle.emerald;
  Locale? locale; // null => follow device

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    final t = p.getString('theme');
    if (t != null) themeMode = ThemeMode.values.byName(t);
    final st = p.getString('style');
    if (st != null) style = ThemeStyle.values.byName(st);
    final l = p.getString('lang');
    if (l != null) locale = Locale(l);
    notifyListeners();
  }

  String effectiveLang() => (locale ?? ui.PlatformDispatcher.instance.locale).languageCode == 'ar' ? 'ar' : 'en';

  Future<void> toggleLocale() async {
    locale = Locale(effectiveLang() == 'ar' ? 'en' : 'ar');
    notifyListeners();
    (await SharedPreferences.getInstance()).setString('lang', locale!.languageCode);
  }

  Future<void> toggleTheme(Brightness current) async {
    themeMode = current == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
    (await SharedPreferences.getInstance()).setString('theme', themeMode.name);
  }

  Future<void> toggleStyle() async {
    style = style == ThemeStyle.emerald ? ThemeStyle.mono : ThemeStyle.emerald;
    notifyListeners();
    (await SharedPreferences.getInstance()).setString('style', style.name);
  }
}
