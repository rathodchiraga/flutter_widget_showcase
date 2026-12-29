import 'package:flutter/material.dart';

import '../../core/widgets/demo_card.dart';
import '../layout/widgets/demo_box.dart';

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    Widget card(String title, String interview, Widget child) => DemoCard(
      title: title,
      use: 'Adapt to the screen. Rotate the device to compare.',
      interview: interview,
      child: child,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Responsive & Adaptive')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            card(
              'MediaQuery',
              'sizeOf rebuilds only when the size changes.',
              Text('${size.width.round()} x ${size.height.round()}'),
            ),
            card(
              'LayoutBuilder',
              'Uses parent constraints, not screen size.',
              LayoutBuilder(
                builder: (_, c) =>
                    DemoBox(c.maxWidth < 600 ? 'Phone layout' : 'Wide layout'),
              ),
            ),
            card(
              'OrientationBuilder',
              'It compares the parent width and height, not the device.',
              SizedBox(
                height: 50,
                child: OrientationBuilder(
                  builder: (_, orientation) => DemoBox(orientation.name),
                ),
              ),
            ),
            card(
              'SafeArea',
              'Avoids notches and system bars. This page uses it.',
              const SafeArea(
                minimum: EdgeInsets.all(12),
                child: DemoBox('minimum: 12'),
              ),
            ),
            card(
              'AspectRatio',
              'Keeps a fixed width to height ratio.',
              const AspectRatio(aspectRatio: 3, child: DemoBox('3 : 1')),
            ),
            card(
              'FractionallySizedBox',
              'Sizes as a share of the parent.',
              const FractionallySizedBox(
                widthFactor: 0.5,
                child: DemoBox('50%'),
              ),
            ),
            card(
              'ConstrainedBox',
              'maxWidth stops content stretching on tablets.',
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 240),
                child: const DemoBox('max 240', width: double.infinity),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
