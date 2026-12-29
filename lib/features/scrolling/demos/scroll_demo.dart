import 'package:flutter/widgets.dart';

class ScrollDemo {
  const ScrollDemo(
    this.title,
    this.interview,
    this.body, {
    this.hasOwnScaffold = false,
  });

  final String title;
  final String interview;
  final Widget body;
  final bool hasOwnScaffold;
}
