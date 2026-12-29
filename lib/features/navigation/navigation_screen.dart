import 'package:flutter/material.dart';

import 'demos/route_demos.dart';
import 'demos/shell_demos.dart';

class NavigationScreen extends StatelessWidget {
  const NavigationScreen({super.key});

  static const _demos = <(String, String, Widget)>[
    (
      'MaterialApp & CupertinoApp',
      'Use one app widget at the root.',
      InfoPage(
        'MaterialApp gives Material theme and navigation. '
        'CupertinoApp gives iOS styling.',
      ),
    ),
    (
      'Router',
      'Declarative navigation, used for deep links and web URLs.',
      InfoPage(
        'MaterialApp.router takes a routerConfig, for example '
        'from the go_router package.',
      ),
    ),
    (
      'Navigator',
      'A stack of routes: push adds, pop removes.',
      NavigatorDemo(),
    ),
    ('PopScope', 'Control or block the back action.', PopScopeDemo()),
    (
      'Scaffold, AppBar, Drawer, EndDrawer',
      'Basic page structure.',
      ScaffoldDemo(),
    ),
    ('SliverAppBar', 'An app bar that collapses on scroll.', SliverDemo()),
    ('NavigationBar', 'Material 3 bottom navigation.', NavigationBarDemo()),
    (
      'BottomNavigationBar',
      'The older bottom navigation widget.',
      LegacyBarDemo(),
    ),
    ('NavigationRail', 'Side navigation for wide screens.', RailDemo()),
    ('TabBar & TabBarView', 'They share one TabController.', TabsDemo()),
    (
      'BottomAppBar',
      'Bottom actions, often with a notched FAB.',
      BottomAppBarDemo(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigation Widgets')),
      body: ListView(
        children: [
          for (final (title, interview, page) in _demos)
            ListTile(
              title: Text(title),
              subtitle: Text(interview),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => page),
              ),
            ),
        ],
      ),
    );
  }
}
