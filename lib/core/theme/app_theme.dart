import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const _seed = Colors.indigo;

  static final light = ThemeData(colorSchemeSeed: _seed);
  static final dark = ThemeData(
    colorSchemeSeed: _seed,
    brightness: Brightness.dark,
  );
}
