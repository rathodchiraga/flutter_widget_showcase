import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';

class SelectionButtons extends StatefulWidget {
  const SelectionButtons({super.key});

  @override
  State<SelectionButtons> createState() => _SelectionButtonsState();
}

class _SelectionButtonsState extends State<SelectionButtons> {
  static const _languages = ['Dart', 'Java', 'Kotlin'];

  String _language = 'Dart';
  String _menu = 'None';
  String _anchor = 'None';
  Set<String> _view = {'Day'};

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DemoCard(
          title: 'DropdownButton',
          use: 'Pick one value from a short list.',
          interview: 'value must match exactly one item, or be null.',
          child: DropdownButton<String>(
            value: _language,
            items: [
              for (final l in _languages)
                DropdownMenuItem(value: l, child: Text(l)),
            ],
            onChanged: (v) => setState(() => _language = v ?? _language),
          ),
        ),
        DemoCard(
          title: 'PopupMenuButton',
          use: 'Overflow menu. Selected: $_menu',
          interview: 'onSelected returns the chosen item value.',
          child: PopupMenuButton<String>(
            onSelected: (v) => setState(() => _menu = v),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'Edit', child: Text('Edit')),
              PopupMenuItem(value: 'Share', child: Text('Share')),
            ],
          ),
        ),
        DemoCard(
          title: 'MenuAnchor',
          use: 'Material 3 menu. Selected: $_anchor',
          interview: 'You control open and close with MenuController.',
          child: MenuAnchor(
            menuChildren: [
              for (final option in ['Profile', 'Settings'])
                MenuItemButton(
                  onPressed: () => setState(() => _anchor = option),
                  child: Text(option),
                ),
            ],
            builder: (context, controller, _) => OutlinedButton(
              onPressed: () =>
                  controller.isOpen ? controller.close() : controller.open(),
              child: const Text('Open menu'),
            ),
          ),
        ),
        DemoCard(
          title: 'SegmentedButton',
          use: 'Choose between a few related options.',
          interview: 'selected is a Set, so multi-select is supported.',
          child: SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Day', label: Text('Day')),
              ButtonSegment(value: 'Week', label: Text('Week')),
              ButtonSegment(value: 'Month', label: Text('Month')),
            ],
            selected: _view,
            onSelectionChanged: (v) => setState(() => _view = v),
          ),
        ),
      ],
    );
  }
}
