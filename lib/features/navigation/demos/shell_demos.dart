import 'package:flutter/material.dart';

const _icons = [Icons.home, Icons.search, Icons.person];
const _labels = ['Home', 'Search', 'Profile'];

Widget _page(int index) => Center(child: Text(_labels[index]));

class ScaffoldDemo extends StatelessWidget {
  const ScaffoldDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Swipe from either edge')),
      drawer: const Drawer(child: Center(child: Text('Drawer'))),
      endDrawer: const Drawer(child: Center(child: Text('EndDrawer'))),
      body: Builder(
        builder: (context) => Center(
          child: OutlinedButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            child: const Text('Open drawer'),
          ),
        ),
      ),
    );
  }
}

class SliverDemo extends StatelessWidget {
  const SliverDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar.large(title: Text('SliverAppBar')),
          SliverList.builder(
            itemCount: 30,
            itemBuilder: (_, i) => ListTile(title: Text('Item $i')),
          ),
        ],
      ),
    );
  }
}

class NavigationBarDemo extends StatefulWidget {
  const NavigationBarDemo({super.key});

  @override
  State<NavigationBarDemo> createState() => _NavigationBarDemoState();
}

class _NavigationBarDemoState extends State<NavigationBarDemo> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NavigationBar')),
      body: _page(_index),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          for (var i = 0; i < 3; i++)
            NavigationDestination(icon: Icon(_icons[i]), label: _labels[i]),
        ],
      ),
    );
  }
}

class LegacyBarDemo extends StatefulWidget {
  const LegacyBarDemo({super.key});

  @override
  State<LegacyBarDemo> createState() => _LegacyBarDemoState();
}

class _LegacyBarDemoState extends State<LegacyBarDemo> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BottomNavigationBar')),
      body: _page(_index),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          for (var i = 0; i < 3; i++)
            BottomNavigationBarItem(icon: Icon(_icons[i]), label: _labels[i]),
        ],
      ),
    );
  }
}

class RailDemo extends StatefulWidget {
  const RailDemo({super.key});

  @override
  State<RailDemo> createState() => _RailDemoState();
}

class _RailDemoState extends State<RailDemo> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NavigationRail')),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _index,
            labelType: NavigationRailLabelType.all,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: [
              for (var i = 0; i < 3; i++)
                NavigationRailDestination(
                  icon: Icon(_icons[i]),
                  label: Text(_labels[i]),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _page(_index)),
        ],
      ),
    );
  }
}

class TabsDemo extends StatelessWidget {
  const TabsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tabs'),
          bottom: TabBar(tabs: [for (final label in _labels) Tab(text: label)]),
        ),
        body: TabBarView(children: [for (var i = 0; i < 3; i++) _page(i)]),
      ),
    );
  }
}

class BottomAppBarDemo extends StatelessWidget {
  const BottomAppBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BottomAppBar')),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        child: Row(
          children: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.menu)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          ],
        ),
      ),
    );
  }
}
