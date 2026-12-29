import 'package:flutter/material.dart';

import 'scroll_demo.dart';

Widget _tile(BuildContext context, int i) => ListTile(title: Text('Item $i'));

final otherDemos = <ScrollDemo>[
  ScrollDemo(
    'CustomScrollView',
    'Combines slivers in one scroll view.',
    Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            pinned: true,
            expandedHeight: 160,
            flexibleSpace: FlexibleSpaceBar(title: Text('Slivers')),
          ),
          SliverList.builder(itemCount: 30, itemBuilder: _tile),
        ],
      ),
    ),
    hasOwnScaffold: true,
  ),
  ScrollDemo(
    'NestedScrollView',
    'Links an outer header scroll with inner lists.',
    Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (_, _) => const [
          SliverAppBar(floating: true, title: Text('NestedScrollView')),
        ],
        body: ListView.builder(itemCount: 30, itemBuilder: _tile),
      ),
    ),
    hasOwnScaffold: true,
  ),
  ScrollDemo(
    'PageView',
    'Swipeable pages, common for onboarding.',
    PageView(
      children: [for (var i = 1; i <= 3; i++) Center(child: Text('Page $i'))],
    ),
  ),
  const ScrollDemo(
    'ReorderableListView',
    'Every item needs a unique key. Long press to drag.',
    _Reorder(),
  ),
  const ScrollDemo(
    'RefreshIndicator',
    'onRefresh must return a Future. Pull down.',
    _Refresh(),
  ),
  const ScrollDemo(
    'Scrollbar',
    'Share a ScrollController to keep the thumb visible.',
    _Bar(),
  ),
  const ScrollDemo(
    'NotificationListener',
    'Listens to scroll events bubbling up the tree.',
    _Listen(),
  ),
];

class _Reorder extends StatefulWidget {
  const _Reorder();

  @override
  State<_Reorder> createState() => _ReorderState();
}

class _ReorderState extends State<_Reorder> {
  final _items = ['Dart', 'Flutter', 'Firebase', 'Git'];

  @override
  Widget build(BuildContext context) {
    return ReorderableListView(
      onReorder: (oldIndex, newIndex) => setState(() {
        if (newIndex > oldIndex) newIndex--;
        _items.insert(newIndex, _items.removeAt(oldIndex));
      }),
      children: [
        for (final item in _items)
          ListTile(key: ValueKey(item), title: Text(item)),
      ],
    );
  }
}

class _Refresh extends StatefulWidget {
  const _Refresh();

  @override
  State<_Refresh> createState() => _RefreshState();
}

class _RefreshState extends State<_Refresh> {
  int _count = 0;

  Future<void> _load() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    if (mounted) setState(() => _count++);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [ListTile(title: Text('Refreshed $_count times'))],
      ),
    );
  }
}

class _Bar extends StatefulWidget {
  const _Bar();

  @override
  State<_Bar> createState() => _BarState();
}

class _BarState extends State<_Bar> {
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _controller,
      thumbVisibility: true,
      child: ListView.builder(
        controller: _controller,
        itemCount: 60,
        itemBuilder: _tile,
      ),
    );
  }
}

class _Listen extends StatefulWidget {
  const _Listen();

  @override
  State<_Listen> createState() => _ListenState();
}

class _ListenState extends State<_Listen> {
  double _offset = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text('Offset: ${_offset.round()}'),
        ),
        Expanded(
          child: NotificationListener<ScrollUpdateNotification>(
            onNotification: (notification) {
              setState(() => _offset = notification.metrics.pixels);
              return false;
            },
            child: ListView.builder(itemCount: 60, itemBuilder: _tile),
          ),
        ),
      ],
    );
  }
}
