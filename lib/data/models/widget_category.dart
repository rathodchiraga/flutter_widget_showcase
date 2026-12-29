import 'package:flutter/widgets.dart';

class WidgetCategory {
  const WidgetCategory(this.title, {this.builder});

  final String title;

  /// Null means the category is not built yet.
  final WidgetBuilder? builder;
}
