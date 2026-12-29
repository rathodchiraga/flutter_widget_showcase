import 'package:flutter/material.dart';

import '../../core/widgets/demo_card.dart';
import '../layout/widgets/demo_box.dart';

class StackScreen extends StatefulWidget {
  const StackScreen({super.key});

  @override
  State<StackScreen> createState() => _StackScreenState();
}

class _StackScreenState extends State<StackScreen> {
  bool _rtl = false;
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final back = Theme.of(context).colorScheme.surfaceContainerHighest;

    Widget area(List<Widget> children) => Container(
      width: 240,
      height: 120,
      color: back,
      child: Stack(children: children),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Stack & Position')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          DemoCard(
            title: 'Stack',
            use: 'Place widgets on top of each other.',
            interview: 'The last child is painted on top.',
            child: Stack(
              alignment: Alignment.center,
              children: const [
                DemoBox('', width: 140, height: 100),
                CircleAvatar(radius: 30),
                Icon(Icons.person, size: 36),
              ],
            ),
          ),
          DemoCard(
            title: 'Positioned',
            use: 'Pin a Stack child using top, right, bottom or left.',
            interview: 'It must be inside a Stack.',
            child: area(const [
              Positioned(top: 8, left: 8, child: DemoBox('Top left')),
              Positioned(bottom: 8, right: 8, child: DemoBox('Bottom right')),
            ]),
          ),
          DemoCard(
            title: 'PositionedDirectional',
            use: 'Pin using start and end, for LTR and RTL languages.',
            interview: 'start is left in LTR and right in RTL.',
            child: Column(
              children: [
                Directionality(
                  textDirection: _rtl ? TextDirection.rtl : TextDirection.ltr,
                  child: area(const [
                    PositionedDirectional(
                      start: 8,
                      top: 40,
                      child: DemoBox('start'),
                    ),
                  ]),
                ),
                SwitchListTile(
                  title: const Text('Right to left'),
                  value: _rtl,
                  onChanged: (value) => setState(() => _rtl = value),
                ),
              ],
            ),
          ),
          DemoCard(
            title: 'IndexedStack',
            use: 'Show one child at a time. Type, switch tabs and return.',
            interview: 'All children stay alive, so their state is kept.',
            child: Column(
              children: [
                IndexedStack(
                  index: _index,
                  children: const [
                    TextField(decoration: InputDecoration(labelText: 'Name')),
                    TextField(decoration: InputDecoration(labelText: 'City')),
                  ],
                ),
                const SizedBox(height: 8),
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 0, label: Text('Tab 1')),
                    ButtonSegment(value: 1, label: Text('Tab 2')),
                  ],
                  selected: {_index},
                  onSelectionChanged: (value) =>
                      setState(() => _index = value.first),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
