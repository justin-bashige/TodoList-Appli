import 'package:flutter/material.dart';
// import 'package:db_exos/pages/notifications.dart';

class ManagementProvider with ChangeNotifier {
  bool _isClicked = false;
  bool get isClicked => _isClicked;
  void iconColor() {
    _isClicked = !_isClicked;
    notifyListeners();
  }

  // int _value = 0;
  // int get value => _value;

  // void increment() {
  //   _value++;
  //   notifyListeners();
  // }

  // void decrement() {
  //   _value--;
  //   notifyListeners();
  // }

  // void reset() {
  //   _value = 0;
  //   notifyListeners();
  // }
}

// class ManageCrud with ChangeNotifier {}
