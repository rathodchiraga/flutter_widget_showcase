import 'package:flutter/material.dart';

import '../../core/widgets/demo_card.dart';
import '../layout/widgets/demo_box.dart';

class RowColumnScreen extends StatefulWidget {
  const RowColumnScreen({super.key});

  @override
  State<RowColumnScreen> createState() => _RowColumnScreenState();
}

class _RowColumnScreenState extends State<RowColumnScreen> {
  MainAxisAlignment _main = MainAxisAlignment.start;
  CrossAxisAlignment _cross = CrossAxisAlignment.center;
  Axis _direction = Axis.horizontal;

  static const _boxes = [
    DemoBox('A', width: 40, height: 40),
    DemoBox('B', width: 40, height: 60),
    DemoBox('C', width: 40, height: 40),
  ];

  @override
  Widget build(BuildContext context) {
    final back = Theme.of(context).colorScheme.surfaceContainerHighest;

    Widget area(Widget child) => Container(
      width: double.infinity,
      height: 180,
      color: back,
      child: child,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Row & Column')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          DropdownButtonFormField<MainAxisAlignment>(
            initialValue: _main,
            decoration: const InputDecoration(labelText: 'mainAxisAlignment'),
            items: [
              for (final value in MainAxisAlignment.values)
                DropdownMenuItem(value: value, child: Text(value.name)),
            ],
            onChanged: (value) => setState(() => _main = value ?? _main),
          ),
          DropdownButtonFormField<CrossAxisAlignment>(
            initialValue: _cross,
            decoration: const InputDecoration(labelText: 'crossAxisAlignment'),
            items: [
              // baseline needs a textBaseline, so it is left out here.
              for (final value in CrossAxisAlignment.values)
                if (value != CrossAxisAlignment.baseline)
                  DropdownMenuItem(value: value, child: Text(value.name)),
            ],
            onChanged: (value) => setState(() => _cross = value ?? _cross),
          ),
          const SizedBox(height: 12),
          DemoCard(
            title: 'Row',
            use: 'Arrange children horizontally.',
            interview: 'Main axis is horizontal, cross axis is vertical.',
            child: area(
              Row(
                mainAxisAlignment: _main,
                crossAxisAlignment: _cross,
                children: _boxes,
              ),
            ),
          ),
          DemoCard(
            title: 'Column',
            use: 'Arrange children vertically.',
            interview:
                'A ListView inside a Column needs Expanded, otherwise '
                'its height is unbounded.',
            child: area(
              Column(
                mainAxisAlignment: _main,
                crossAxisAlignment: _cross,
                children: _boxes,
              ),
            ),
          ),
          DemoCard(
            title: 'Flex',
            use: 'Use when the direction changes at runtime.',
            interview: 'Row and Column both extend Flex.',
            child: Column(
              children: [
                area(
                  Flex(
                    direction: _direction,
                    mainAxisAlignment: _main,
                    crossAxisAlignment: _cross,
                    children: _boxes,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      setState(() => _direction = flipAxis(_direction)),
                  child: Text('Direction: ${_direction.name}'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
