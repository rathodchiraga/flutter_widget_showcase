import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';
import 'demo_box.dart';

class PositionDemos extends StatelessWidget {
  const PositionDemos({super.key});

  @override
  Widget build(BuildContext context) {
    final back = Theme.of(context).colorScheme.surfaceContainerHighest;

    Widget area(Widget child) =>
        Container(width: 220, height: 90, color: back, child: child);

    return Column(
      children: [
        DemoCard(
          title: 'Padding',
          use: 'Space inside, around a child.',
          interview: 'Container builds its margin using a Padding widget.',
          child: ColoredBox(
            color: back,
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: DemoBox('20 px'),
            ),
          ),
        ),
        DemoCard(
          title: 'Center',
          use: 'Place a child in the middle.',
          interview: 'Center is an Align with Alignment.center.',
          child: area(const Center(child: DemoBox('Center'))),
        ),
        DemoCard(
          title: 'Align',
          use: 'Place a child at any alignment.',
          interview: 'Alignment(0, 0) is the middle; (1, 1) is bottom right.',
          child: area(
            const Align(
              alignment: Alignment.bottomRight,
              child: DemoBox('Align'),
            ),
          ),
        ),
        DemoCard(
          title: 'OverflowBox',
          use: 'Allow a child to be bigger than its parent.',
          interview: 'It paints outside without an overflow warning.',
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: 80,
              height: 50,
              color: back,
              child: const OverflowBox(
                maxWidth: 120,
                maxHeight: 80,
                child: DemoBox('Bigger', width: 110, height: 70),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
