import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';
import 'demo_box.dart';

class FlexDemos extends StatelessWidget {
  const FlexDemos({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const DemoCard(
          title: 'Expanded',
          use: 'Fill the remaining space in a Row or Column.',
          interview: 'Expanded is Flexible with FlexFit.tight.',
          child: Row(
            children: [
              Expanded(flex: 2, child: DemoBox('flex 2')),
              SizedBox(width: 8),
              Expanded(child: DemoBox('flex 1')),
            ],
          ),
        ),
        const DemoCard(
          title: 'Flexible',
          use: 'Share space but allow a smaller child.',
          interview: 'The default fit is FlexFit.loose.',
          child: Row(
            children: [
              Flexible(child: DemoBox('Small')),
              SizedBox(width: 8),
              Flexible(child: DemoBox('A longer text that can wrap lines')),
            ],
          ),
        ),
        const DemoCard(
          title: 'Spacer',
          use: 'Push widgets apart.',
          interview: 'Works only inside Row, Column or Flex.',
          child: Row(children: [DemoBox('Left'), Spacer(), DemoBox('Right')]),
        ),
        DemoCard(
          title: 'Wrap',
          use: 'Move children to the next line when space ends.',
          interview: 'Fixes Row overflow for chips and tags.',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tag in ['Flutter', 'Dart', 'Firebase', 'REST', 'Git'])
                Chip(label: Text(tag)),
            ],
          ),
        ),
        DemoCard(
          title: 'LayoutBuilder',
          use: 'Build UI from the parent constraints.',
          interview: 'MediaQuery gives screen size; this gives parent limits.',
          child: LayoutBuilder(
            builder: (context, constraints) {
              final kind = constraints.maxWidth < 600 ? 'Mobile' : 'Wide';
              return DemoBox('$kind: ${constraints.maxWidth.round()} px');
            },
          ),
        ),
      ],
    );
  }
}
