
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier{
  ThemeMode _tema = ThemeMode.light;
  ThemeMode get tema => _tema;
  bool get isDarkMode => _tema == ThemeMode.dark;

  String _userName = 'Pengguna Default';
  String get userName => _userName;

  static const String _temaKey = 'theme_key';
  static const String _userKey = 'user_name_key';

  ThemeProvider(){
    _loadTema();
    _loadUserName();
  }
  
  void _loadTema() async{
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_temaKey) ?? false;
    _tema = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void _loadUserName() async{
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString(_userKey) ?? 'Pengguna Default';
    notifyListeners();
  }

  void saveUserName(String name) async{
    _userName = name;
    notifyListeners(); // Perbarui UI
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, name); // Simpan ke storage
  }

  void toggleTheme(bool isOn) async{
    _tema = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_temaKey, isOn);
  }
}