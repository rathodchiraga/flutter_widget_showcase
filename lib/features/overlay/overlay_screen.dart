import 'package:flutter/material.dart';

import '../../core/widgets/demo_card.dart';

class OverlayScreen extends StatefulWidget {
  const OverlayScreen({super.key});

  @override
  State<OverlayScreen> createState() => _OverlayScreenState();
}

class _OverlayScreenState extends State<OverlayScreen> {
  OverlayEntry? _entry;
  String _result = 'none';
  bool _barrier = false;

  void _notify(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: SnackBarAction(label: 'OK', onPressed: () {}),
        ),
      );
  }

  Future<void> _show(WidgetBuilder builder) async {
    final result = await showDialog<String>(context: context, builder: builder);
    if (mounted) setState(() => _result = result ?? 'dismissed');
  }

  void _toggleEntry() {
    if (_entry != null) {
      _closeEntry();
      return;
    }
    _entry = OverlayEntry(
      builder: (_) => Positioned(
        top: 100,
        right: 16,
        child: Material(
          elevation: 6,
          child: TextButton(
            onPressed: _closeEntry,
            child: const Text('Overlay entry: tap to close'),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_entry!);
  }

  void _closeEntry() {
    _entry?.remove();
    _entry?.dispose();
    _entry = null;
  }

  @override
  void dispose() {
    _closeEntry();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget button(String label, VoidCallback onPressed) =>
        OutlinedButton(onPressed: onPressed, child: Text(label));

    return Scaffold(
      appBar: AppBar(title: const Text('Dialog & Overlay')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          DemoCard(
            title: 'AlertDialog, SimpleDialog, Dialog',
            use: 'Confirm, choose or show custom content. Result: $_result',
            interview: 'showDialog returns a Future with the popped value.',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                button('Alert', () {
                  _show(
                    (context) => AlertDialog(
                      title: const Text('Save changes?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, 'no'),
                          child: const Text('No'),
                        ),
                        FilledButton(
                          onPressed: () => Navigator.pop(context, 'yes'),
                          child: const Text('Yes'),
                        ),
                      ],
                    ),
                  );
                }),
                button('Simple', () {
                  _show(
                    (context) => SimpleDialog(
                      title: const Text('Pick a language'),
                      children: [
                        for (final item in ['Dart', 'Kotlin'])
                          SimpleDialogOption(
                            onPressed: () => Navigator.pop(context, item),
                            child: Text(item),
                          ),
                      ],
                    ),
                  );
                }),
                button('Custom', () {
                  _show(
                    (context) => const Dialog(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('Custom dialog content'),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          DemoCard(
            title: 'SnackBar',
            use: 'Short message at the bottom.',
            interview: 'Shown through ScaffoldMessenger.',
            child: button('SnackBar', () => _notify('Saved')),
          ),
          const DemoCard(
            title: 'Tooltip',
            use: 'Hint on long press or mouse hover.',
            interview: 'It also helps screen reader users.',
            child: Tooltip(
              message: 'More information',
              child: Icon(Icons.info, size: 36),
            ),
          ),
          DemoCard(
            title: 'Overlay & OverlayEntry',
            use: 'Float a widget above the whole screen.',
            interview: 'remove() and dispose() the entry you create.',
            child: button('Toggle entry', _toggleEntry),
          ),
          DemoCard(
            title: 'PopupMenuButton',
            use: 'Overflow menu.',
            interview: 'itemBuilder runs when the menu opens.',
            child: PopupMenuButton<String>(
              onSelected: _notify,
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'Edit', child: Text('Edit')),
              ],
            ),
          ),
          DemoCard(
            title: 'MenuBar',
            use: 'Desktop style top menu.',
            interview: 'Built from SubmenuButton and MenuItemButton.',
            child: MenuBar(
              children: [
                SubmenuButton(
                  menuChildren: [
                    MenuItemButton(
                      onPressed: () => _notify('New'),
                      child: const Text('New'),
                    ),
                  ],
                  child: const Text('File'),
                ),
              ],
            ),
          ),
          DemoCard(
            title: 'MenuAnchor',
            use: 'Attach a menu to any widget.',
            interview: 'MenuController opens and closes it.',
            child: MenuAnchor(
              menuChildren: [
                MenuItemButton(
                  onPressed: () => _notify('Profile'),
                  child: const Text('Profile'),
                ),
              ],
              builder: (_, controller, _) => button(
                'Open menu',
                () =>
                    controller.isOpen ? controller.close() : controller.open(),
              ),
            ),
          ),
          DemoCard(
            title: 'ModalBarrier',
            use: 'Block touches behind it, for example while loading.',
            interview: 'Dialogs use it to dim the background.',
            child: SizedBox(
              height: 100,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  button('Start loading', () async {
                    setState(() => _barrier = true);
                    await Future<void>.delayed(const Duration(seconds: 2));
                    if (mounted) setState(() => _barrier = false);
                  }),
                  if (_barrier) ...const [
                    ModalBarrier(dismissible: false, color: Colors.black38),
                    CircularProgressIndicator(),
                  ],
                ],
              ),
            ),
          ),
          DemoCard(
            title: 'BottomSheet',
            use: 'Extra options from the bottom.',
            interview: 'A modal sheet blocks the rest of the screen.',
            child: button('Open sheet', () {
              showModalBottomSheet<void>(
                context: context,
                builder: (_) =>
                    const SafeArea(child: ListTile(title: Text('Share'))),
              );
            }),
          ),
        ],
      ),
    );
  }
}
