import 'package:flutter/material.dart';

import 'scroll_demo.dart';

Widget _tile(BuildContext context, int i) => ListTile(title: Text('Item $i'));

final listDemos = <ScrollDemo>[
  ScrollDemo(
    'SingleChildScrollView',
    'Builds everything at once; use for small content.',
    SingleChildScrollView(
      child: Column(
        children: [
          for (var i = 0; i < 30; i++) ListTile(title: Text('Field $i')),
        ],
      ),
    ),
  ),
  ScrollDemo(
    'ListView',
    'Default constructor suits a short fixed list.',
    ListView(
      children: const [
        ListTile(title: Text('Profile')),
        ListTile(title: Text('Settings')),
      ],
    ),
  ),
  const ScrollDemo(
    'ListView.builder',
    'Builds items lazily, good for long lists.',
    _BuilderList(),
  ),
  ScrollDemo(
    'ListView.separated',
    'Adds a separator between items.',
    ListView.separated(
      itemCount: 30,
      itemBuilder: _tile,
      separatorBuilder: (_, _) => const Divider(),
    ),
  ),
  ScrollDemo(
    'ListView.custom',
    'Gives control through a SliverChildDelegate.',
    ListView.custom(
      childrenDelegate: SliverChildBuilderDelegate(_tile, childCount: 30),
    ),
  ),
];

class _BuilderList extends StatelessWidget {
  const _BuilderList();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemCount: 1000, itemBuilder: _tile);
  }
}
