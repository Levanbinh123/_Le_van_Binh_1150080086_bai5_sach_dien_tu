import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sachdientufe/screen/book_reader_screen.dart';
import 'package:sachdientufe/utils/shared_pref_service.dart';
import 'package:sachdientufe/viewmodel/book_viewmodel.dart';

void main() {
  final sharedPref = SharedPrefService();
  runApp(
    ChangeNotifierProvider(
      create: (_) => BookViewModel(sharedPref: sharedPref),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: BookReaderScreen(),
      ),
    ),
  );
}
