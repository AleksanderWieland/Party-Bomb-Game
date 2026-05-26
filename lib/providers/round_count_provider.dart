import 'package:flutter/material.dart';

class RoundCounter with ChangeNotifier {
  int _round = 1;

  int get round => _round;

  void increment() {
    _round++;
    notifyListeners();
  }

  void reset() {
    _round = 1;
    notifyListeners();
  }
}
