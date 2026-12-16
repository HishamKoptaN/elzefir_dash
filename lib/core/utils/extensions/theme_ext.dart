import 'package:material_ui/material_ui.dart';

extension ThemeExt on BuildContext {
  ColorScheme get colorScheme {
    return Theme.of(this).colorScheme;
  }
  TextTheme get textTheme {
    return Theme.of(this).textTheme;
  }
}