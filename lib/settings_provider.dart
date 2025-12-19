import 'package:flutter/material.dart';

class SettingsProvider with ChangeNotifier {
  Color _appBackgroundColor = const Color(0xFFF5F5F5);
  Color get appBackgroundColor => _appBackgroundColor;

  Color _navBarColor = Colors.blue;
  Color get navBarColor => _navBarColor;

  double _navBarTransparency = 1.0; // No transparency for the light theme
  double get navBarTransparency => _navBarTransparency;

  double _navBarBlur = 0.0; // No blur for the light theme
  double get navBarBlur => _navBarBlur;

  void setAppBackgroundColor(Color color) {
    _appBackgroundColor = color;
    notifyListeners();
  }

  void setNavBarColor(Color color) {
    _navBarColor = color;
    notifyListeners();
  }

  void setNavBarTransparency(double transparency) {
    _navBarTransparency = transparency;
    notifyListeners();
  }

  void setNavBarBlur(double blur) {
    _navBarBlur = blur;
    notifyListeners();
  }
}
