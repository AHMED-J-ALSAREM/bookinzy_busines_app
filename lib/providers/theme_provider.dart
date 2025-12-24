import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;
  
  // للتوافق مع الكود القديم
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  ThemeProvider() {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // تحقق من القيمة القديمة (boolean) وحولها
      if (prefs.containsKey('isDarkMode')) {
        final oldValue = prefs.getBool('isDarkMode') ?? false;
        _themeMode = oldValue ? ThemeMode.dark : ThemeMode.light;
        // احذف القيمة القديمة واحفظ الجديدة
        await prefs.remove('isDarkMode');
        await prefs.setInt('themeMode', _themeMode.index);
      } else {
        final themeIndex = prefs.getInt('themeMode') ?? 0; // 0 = system (default)
        // تأكد من أن القيمة ضمن النطاق الصحيح
        if (themeIndex >= 0 && themeIndex < ThemeMode.values.length) {
          _themeMode = ThemeMode.values[themeIndex];
        } else {
          _themeMode = ThemeMode.system; // القيمة الافتراضية
        }
      }
      notifyListeners();
    } catch (e) {
      // في حالة أي خطأ، استخدم الوضع التلقائي
      _themeMode = ThemeMode.system;
      notifyListeners();
    }
  }

  Future<void> toggleTheme() async {
    // Toggle between light and dark (skip system)
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', _themeMode.index);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', mode.index);
    notifyListeners();
  }
  
  // للتوافق مع الكود القديم
  Future<void> setThemeModeOld(bool isDark) async {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', _themeMode.index);
    notifyListeners();
  }
}


