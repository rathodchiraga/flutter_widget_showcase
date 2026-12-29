import 'package:flutter/material.dart';

import '../../core/widgets/demo_card.dart';

class MaterialCardScreen extends StatefulWidget {
  const MaterialCardScreen({super.key});

  @override
  State<MaterialCardScreen> createState() => _MaterialCardScreenState();
}

class _MaterialCardScreenState extends State<MaterialCardScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  String _size = 'M';
  bool _filter = false;
  bool _showInput = true;
  bool _panelOpen = false;

  void _notify(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListTile(
          title: const Text('Bottom sheet'),
          trailing: TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(title: const Text('Card & Material')),
      drawer: const Drawer(
        child: SafeArea(child: ListTile(title: Text('Drawer item'))),
      ),
      endDrawer: const NavigationDrawer(
        children: [
          NavigationDrawerDestination(
            icon: Icon(Icons.home),
            label: Text('Home'),
          ),
          NavigationDrawerDestination(
            icon: Icon(Icons.settings),
            label: Text('Settings'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          DemoCard(
            title: 'Material',
            use: 'The surface that draws elevation and ink effects.',
            interview: 'InkWell needs a Material ancestor to show ripples.',
            child: Material(
              elevation: 4,
              color: colors.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _notify('Material tapped'),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Tap for ripple'),
                ),
              ),
            ),
          ),
          const DemoCard(
            title: 'Card & ListTile',
            use: 'Group related information in a row.',
            interview: 'ListTile has leading, title, subtitle and trailing.',
            child: Card.outlined(
              child: ListTile(
                leading: Icon(Icons.person),
                title: Text('Title'),
                subtitle: Text('Subtitle'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),
          ),
          const DemoCard(
            title: 'Divider & VerticalDivider',
            use: 'Separate content.',
            interview: 'VerticalDivider in a Row needs a bounded height.',
            child: Column(
              children: [
                Divider(thickness: 2),
                SizedBox(
                  height: 32,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Text('Left'), VerticalDivider(), Text('Right')],
                  ),
                ),
              ],
            ),
          ),
          DemoCard(
            title: 'ActionChip, ChoiceChip, FilterChip, InputChip',
            use: 'Compact actions, choices, filters and entries.',
            interview: 'Choice picks one; Filter allows many.',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ActionChip(
                  label: const Text('Action'),
                  onPressed: () => _notify('ActionChip pressed'),
                ),
                for (final size in ['S', 'M', 'L'])
                  ChoiceChip(
                    label: Text(size),
                    selected: _size == size,
                    onSelected: (_) => setState(() => _size = size),
                  ),
                FilterChip(
                  label: const Text('Remote'),
                  selected: _filter,
                  onSelected: (v) => setState(() => _filter = v),
                ),
                if (_showInput)
                  InputChip(
                    label: const Text('flutter'),
                    onDeleted: () => setState(() => _showInput = false),
                  )
                else
                  TextButton(
                    onPressed: () => setState(() => _showInput = true),
                    child: const Text('Restore chip'),
                  ),
              ],
            ),
          ),
          const DemoCard(
            title: 'Badge',
            use: 'Show a count or status dot on an icon.',
            interview: 'Badge.count caps large numbers, such as 999+.',
            child: Badge(
              label: Text('5'),
              child: Icon(Icons.notifications, size: 36),
            ),
          ),
          DemoCard(
            title: 'Drawer, NavigationDrawer, BottomSheet',
            use: 'Side navigation and a panel from the bottom.',
            interview: 'Drawers are opened through ScaffoldState.',
            child: Wrap(
              spacing: 8,
              children: [
                OutlinedButton(
                  onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                  child: const Text('Drawer'),
                ),
                OutlinedButton(
                  onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                  child: const Text('NavigationDrawer'),
                ),
                OutlinedButton(
                  onPressed: _openSheet,
                  child: const Text('BottomSheet'),
                ),
              ],
            ),
          ),
          const DemoCard(
            title: 'ExpansionTile',
            use: 'Expand one row to show details.',
            interview: 'maintainState keeps closed children alive.',
            child: ExpansionTile(
              title: Text('What is Flutter?'),
              children: [ListTile(title: Text('A UI toolkit from Google.'))],
            ),
          ),
          DemoCard(
            title: 'ExpansionPanelList',
            use: 'A list of expandable panels.',
            interview: 'You manage isExpanded in your own state.',
            child: ExpansionPanelList(
              expansionCallback: (_, isExpanded) =>
                  setState(() => _panelOpen = isExpanded),
              children: [
                ExpansionPanel(
                  isExpanded: _panelOpen,
                  headerBuilder: (_, _) =>
                      const ListTile(title: Text('Panel header')),
                  body: const ListTile(title: Text('Panel body')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
