import 'dart:collection';

import 'package:flutter/material.dart';

class CounterModel extends ChangeNotifier {
  int _counter = 0;

  int get counter => _counter;

  void increment() {
    if (_counter < 6) {
      _counter++;
    } else {
      print("many number");
    }

    notifyListeners();
  }

  bool conter = false;

  void decrement() {
    if (_counter > 0) {
      _counter--;
    } else {
      print("not possible");
    }

    notifyListeners();
  }

bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;
  ThemeData get currentTheme => isDarkMode? ThemeData.dark():ThemeData.light();

  void toggleTheme(){
    _isDarkMode =!_isDarkMode;
    notifyListeners();
  }


}
