import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  Future<void> setFontSize(double size) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setDouble('fontSize', size);
  }

  double? getFontSize() {
    SharedPreferences.getInstance().then((prefs) => prefs.getDouble('fontSize'));
  }

  Future<void> setBackgroundColor(Color color) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('bgColor', color.value);
  }

  Color? getBackgroundColor() {
    SharedPreferences.getInstance().then((prefs) {
      final val = prefs.getInt('bgColor');
      return val != null ? Color(val) : null;
    });
  }

  Future<void> setLastPage(int page) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('lastPage', page);
  }

  int? getLastPage() {
    SharedPreferences.getInstance().then((prefs) => prefs.getInt('lastPage'));
  }
}
