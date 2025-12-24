import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FontProvider extends ChangeNotifier {
  String _currentFont = 'ReadexPro';

  String get currentFont => _currentFont;

  FontProvider() {
    loadSavedFont();
  }

  Future<void> loadSavedFont() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _currentFont = prefs.getString('selectedFont') ?? 'ReadexPro';
      notifyListeners();
    } catch (e) {
      // في حالة أي خطأ، استخدم الخط الافتراضي
      _currentFont = 'ReadexPro';
      notifyListeners();
    }
  }

  Future<void> changeFont(String fontFamily) async {
    _currentFont = fontFamily;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedFont', fontFamily);
    notifyListeners();
  }

  TextStyle getTextStyle({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.normal,
    Color? color,
    double? letterSpacing,
    double? height,
    TextDecoration? decoration,
    FontStyle? fontStyle,
  }) {
    return TextStyle(
      fontFamily: _currentFont,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      decoration: decoration,
      fontStyle: fontStyle,
    );
  }
}


