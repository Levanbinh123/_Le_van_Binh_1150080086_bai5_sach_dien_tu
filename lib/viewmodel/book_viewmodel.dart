import 'package:flutter/material.dart';
import '../model/book_page.dart';
import '../utils/shared_pref_service.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

class BookViewModel extends ChangeNotifier {
  List<BookPage> pages = [];
  int currentPage = 0;
  double fontSize = 18;
  Color backgroundColor = Colors.white;

  final SharedPrefService sharedPref;

  BookViewModel({required this.sharedPref}) {
    loadSettings();
    loadBook();
  }

  Future<void> loadBook() async {
    final content = await rootBundle.loadString('book.txt');
    final lines = content.split('\n\n'); // mỗi đoạn là một page
    pages = List.generate(lines.length, (index) => BookPage(index: index, content: lines[index]));
    notifyListeners();
  }

  void goToPage(int index) {
    if (index >= 0 && index < pages.length) {
      currentPage = index;
      saveCurrentPage();
      notifyListeners();
    }
  }

  void setFontSize(double size) {
    fontSize = size;
    saveSettings();
    notifyListeners();
  }

  void setBackgroundColor(Color color) {
    backgroundColor = color;
    saveSettings();
    notifyListeners();
  }

  void loadSettings() {
    fontSize = sharedPref.getFontSize() ?? 18;
    backgroundColor = sharedPref.getBackgroundColor() ?? Colors.white;
    currentPage = sharedPref.getLastPage() ?? 0;
  }

  void saveSettings() {
    sharedPref.setFontSize(fontSize);
    sharedPref.setBackgroundColor(backgroundColor);
  }

  void saveCurrentPage() {
    sharedPref.setLastPage(currentPage);
  }
}
