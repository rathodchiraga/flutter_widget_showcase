import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';
import 'demo_box.dart';

class SizingDemos extends StatelessWidget {
  const SizingDemos({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        DemoCard(
          title: 'Container',
          use: 'Combines size, padding, margin and decoration.',
          interview: 'Use color or decoration.color, never both.',
          child: Container(
            width: 160,
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(color: colors.primary, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('Container'),
          ),
        ),
        DemoCard(
          title: 'SizedBox',
          use: 'Fixed size, or a gap between widgets.',
          interview: 'Lighter than Container and can be const.',
          child: SizedBox(
            width: 180,
            height: 48,
            child: FilledButton(onPressed: () {}, child: const Text('Fixed')),
          ),
        ),
        DemoCard(
          title: 'ConstrainedBox',
          use: 'Set minimum or maximum size.',
          interview: 'Constraints go down, sizes go up, parent sets position.',
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 180, minHeight: 56),
            child: const DemoBox('min 180 x 56'),
          ),
        ),
        DemoCard(
          title: 'UnconstrainedBox',
          use: 'Let a child choose its own size.',
          interview: 'Shows an overflow warning if the child is too big.',
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 220),
            child: const UnconstrainedBox(child: DemoBox('own size')),
          ),
        ),
        DemoCard(
          title: 'LimitedBox',
          use: 'Limit size only when the parent gives no limit.',
          interview: 'Ignored when constraints are already bounded.',
          child: LimitedBox(
            maxHeight: 50,
            child: ColoredBox(
              color: colors.tertiaryContainer,
              child: const SizedBox.expand(),
            ),
          ),
        ),
        const DemoCard(
          title: 'FractionallySizedBox',
          use: 'Size as a fraction of the available space.',
          interview: 'widthFactor 0.6 means 60% of the parent width.',
          child: FractionallySizedBox(widthFactor: 0.6, child: DemoBox('60%')),
        ),
        const DemoCard(
          title: 'FittedBox',
          use: 'Scale a child to fit the space.',
          interview: 'BoxFit.contain is the default.',
          child: SizedBox(
            width: 120,
            height: 40,
            child: FittedBox(
              child: Text('Very long heading', style: TextStyle(fontSize: 32)),
            ),
          ),
        ),
        const DemoCard(
          title: 'AspectRatio',
          use: 'Keep a width to height ratio, such as 16:9.',
          interview: 'Tight parent constraints override the ratio.',
          child: SizedBox(
            width: 192,
            child: AspectRatio(aspectRatio: 16 / 9, child: DemoBox('16:9')),
          ),
        ),
        const DemoCard(
          title: 'IntrinsicHeight',
          use: 'Make Row children as tall as the tallest one.',
          interview: 'Costly: it adds an extra layout pass.',
          child: IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DemoBox('Short'),
                SizedBox(width: 8),
                DemoBox('Two\nlines'),
              ],
            ),
          ),
        ),
        const DemoCard(
          title: 'IntrinsicWidth',
          use: 'Make Column children as wide as the widest one.',
          interview: 'Avoid intrinsic widgets inside long lists.',
          child: IntrinsicWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DemoBox('OK'),
                SizedBox(height: 8),
                DemoBox('A much longer label'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
