import 'package:flutter/material.dart';

class SliverScreen extends StatelessWidget {
  const SliverScreen({super.key});

  static Widget _title(String name, String note) => SliverToBoxAdapter(
    child: ListTile(title: Text(name), subtitle: Text(note)),
  );

  static Widget _tile(BuildContext context, int i) =>
      ListTile(title: Text('Item ${i + 1}'));

  static Widget _cell(BuildContext context, int i) =>
      Card(child: Center(child: Text('${i + 1}')));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            pinned: true,
            expandedHeight: 140,
            flexibleSpace: FlexibleSpaceBar(title: Text('Sliver Widgets')),
          ),
          _title(
            'CustomScrollView & SliverAppBar',
            'This whole page is one CustomScrollView.',
          ),
          SliverPersistentHeader(pinned: true, delegate: _HeaderDelegate()),
          _title(
            'SliverToBoxAdapter',
            'Puts a normal box widget among slivers. These titles use it.',
          ),
          _title('SliverList', 'Builds list items lazily.'),
          SliverList.builder(itemCount: 3, itemBuilder: _tile),
          _title('SliverGrid', 'A grid inside a scroll view.'),
          SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            itemCount: 6,
            itemBuilder: _cell,
          ),
          _title(
            'SliverFixedExtentList',
            'Same height for every item, so scrolling is efficient.',
          ),
          SliverFixedExtentList.builder(
            itemExtent: 48,
            itemCount: 3,
            itemBuilder: _tile,
          ),
          _title('SliverPadding', 'Adds padding around a sliver.'),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            sliver: SliverList.builder(itemCount: 2, itemBuilder: _tile),
          ),
          _title(
            'SliverMainAxisGroup',
            'Groups slivers, so a pinned header leaves with its group.',
          ),
          SliverMainAxisGroup(
            slivers: [
              const PinnedHeaderSliver(
                child: Material(child: ListTile(title: Text('Group header'))),
              ),
              SliverList.builder(itemCount: 6, itemBuilder: _tile),
            ],
          ),
          _title('SliverCrossAxisGroup', 'Places slivers side by side.'),
          SliverCrossAxisGroup(
            slivers: [
              SliverCrossAxisExpanded(
                flex: 2,
                sliver: SliverList.builder(itemCount: 4, itemBuilder: _tile),
              ),
              SliverCrossAxisExpanded(
                flex: 1,
                sliver: SliverList.builder(itemCount: 4, itemBuilder: _cell),
              ),
            ],
          ),
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: Text('SliverFillRemaining fills the space left.'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 48;

  @override
  double get maxExtent => 96;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Material(
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: const Center(child: Text('SliverPersistentHeader')),
    );
  }

  @override
  bool shouldRebuild(covariant _HeaderDelegate oldDelegate) => false;
}
