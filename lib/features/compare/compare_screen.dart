import 'package:flutter/material.dart';

class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key});

  static const _pairs = [
    (
      'Expanded',
      'Must fill its share of space.',
      'Flexible',
      'May be smaller than its share.',
    ),
    (
      'StatelessWidget',
      'Holds no mutable state.',
      'StatefulWidget',
      'Keeps state in a State object.',
    ),
    (
      'ListView.builder',
      'A complete scrollable list.',
      'SliverList',
      'A list inside a CustomScrollView.',
    ),
    (
      'TextField',
      'Input without form support.',
      'TextFormField',
      'Input that validates inside a Form.',
    ),
    (
      'FutureBuilder',
      'One result later.',
      'StreamBuilder',
      'Many results over time.',
    ),
    (
      'Transform',
      'Changes painting, not layout.',
      'RotatedBox',
      'Rotates before layout, in quarter turns.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Compare Widgets')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _pairs.length,
        itemBuilder: (context, index) {
          final (left, leftNote, right, rightNote) = _pairs[index];
          return Card(
            child: ExpansionTile(
              title: Text('$left vs $right'),
              children: [
                ListTile(title: Text(left), subtitle: Text(leftNote)),
                const Divider(height: 1),
                ListTile(title: Text(right), subtitle: Text(rightNote)),
              ],
            ),
          );
        },
      ),
    );
  }
}
