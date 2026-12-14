import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _temaMode = ThemeMode.light;
  ThemeMode get temaMode => _temaMode;

  bool get isDarkMode => _temaMode == ThemeMode.dark;
  static const _temaKunci = 'theme_key'; // kunci
  static const _namaKunci = 'user_name';

  String _userName = '';
  String get userName => _userName;
  bool _isUserNameLoaded = false;
  bool get isUserNameLoaded => _isUserNameLoaded;

  ThemeProvider() {
    _loadPreferences();
  }

  void _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_temaKunci) ?? false;
    _temaMode = isDark ? ThemeMode.dark : ThemeMode.light;
    _userName = prefs.getString(_namaKunci) ?? '';
    _isUserNameLoaded = true;
    notifyListeners();
  }

  Future<void> saveUserName(String name) async {
    final trimmedName = name.trim();
    final prefs = await SharedPreferences.getInstance();
    final saved = await prefs.setString(_namaKunci, trimmedName);
    if (!saved) {
      throw StateError('Nama pengguna gagal disimpan.');
    }

    _userName = trimmedName;
    notifyListeners();
  }

  void toggleTheme(bool isOn) async {
    _temaMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_temaKunci, isOn);
  }
}
