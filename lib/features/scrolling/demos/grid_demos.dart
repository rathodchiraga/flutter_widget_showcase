import 'package:flutter/material.dart';

import 'scroll_demo.dart';

Widget _cell(int i) => Card(child: Center(child: Text('$i')));

const _twoColumns = SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2,
);

final gridDemos = <ScrollDemo>[
  ScrollDemo(
    'GridView',
    'Needs a gridDelegate to decide the columns.',
    GridView(
      gridDelegate: _twoColumns,
      children: [for (var i = 0; i < 12; i++) _cell(i)],
    ),
  ),
  ScrollDemo(
    'GridView.builder',
    'Lazy grid for large data.',
    GridView.builder(
      gridDelegate: _twoColumns,
      itemCount: 200,
      itemBuilder: (_, i) => _cell(i),
    ),
  ),
  ScrollDemo(
    'GridView.count',
    'Fixed number of columns.',
    GridView.count(
      crossAxisCount: 3,
      children: [for (var i = 0; i < 30; i++) _cell(i)],
    ),
  ),
  ScrollDemo(
    'GridView.extent',
    'Maximum tile width; column count adapts.',
    GridView.extent(
      maxCrossAxisExtent: 120,
      children: [for (var i = 0; i < 30; i++) _cell(i)],
    ),
  ),
];
