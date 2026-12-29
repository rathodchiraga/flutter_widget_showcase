import 'package:flutter/material.dart';

import 'widgets/flex_demos.dart';
import 'widgets/position_demos.dart';
import 'widgets/sizing_demos.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [SizingDemos(), PositionDemos(), FlexDemos()],
      ),
    );
  }
}
