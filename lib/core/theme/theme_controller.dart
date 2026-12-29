import 'package:flutter/material.dart';

/// Current theme mode. It resets to system when the app restarts.
final themeMode = ValueNotifier<ThemeMode>(ThemeMode.system);
