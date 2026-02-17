import 'package:flutter/material.dart';

class HidePassword with ChangeNotifier {
  bool _isHidden = true;
  bool get isHidden => _isHidden;
  void togglePasswordView() {
    _isHidden = !_isHidden;
    notifyListeners();
  }
}
