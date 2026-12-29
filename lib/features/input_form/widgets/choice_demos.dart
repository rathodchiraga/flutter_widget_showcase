import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';

class ChoiceDemos extends StatefulWidget {
  const ChoiceDemos({super.key});

  @override
  State<ChoiceDemos> createState() => _ChoiceDemosState();
}

class _ChoiceDemosState extends State<ChoiceDemos> {
  bool _checked = false;
  bool _switched = false;
  String _plan = 'Free';
  double _volume = 40;
  RangeValues _price = const RangeValues(200, 800);
  Set<String> _platforms = {'Android'};

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DemoCard(
          title: 'Checkbox & CheckboxListTile',
          use: 'Turn independent options on or off.',
          interview: 'tristate: true also allows a null value.',
          child: Column(
            children: [
              Checkbox(
                value: _checked,
                onChanged: (v) => setState(() => _checked = v ?? false),
              ),
              CheckboxListTile(
                title: const Text('Tap the whole row'),
                value: _checked,
                onChanged: (v) => setState(() => _checked = v ?? false),
              ),
            ],
          ),
        ),
        DemoCard(
          title: 'Radio & RadioListTile',
          use: 'Choose exactly one option.',
          interview: 'RadioGroup now holds groupValue and onChanged.',
          child: RadioGroup<String>(
            groupValue: _plan,
            onChanged: (v) => setState(() => _plan = v ?? _plan),
            child: const Column(
              children: [
                Radio<String>(value: 'Free'),
                RadioListTile<String>(value: 'Free', title: Text('Free')),
                RadioListTile<String>(value: 'Pro', title: Text('Pro')),
              ],
            ),
          ),
        ),
        DemoCard(
          title: 'Switch & SwitchListTile',
          use: 'Change a setting immediately.',
          interview: 'The widget is controlled: update value with setState.',
          child: Column(
            children: [
              Switch(
                value: _switched,
                onChanged: (v) => setState(() => _switched = v),
              ),
              SwitchListTile(
                title: const Text('Notifications'),
                value: _switched,
                onChanged: (v) => setState(() => _switched = v),
              ),
            ],
          ),
        ),
        DemoCard(
          title: 'Slider',
          use: 'Volume: ${_volume.round()}',
          interview: 'divisions makes the slider move in steps.',
          child: Slider(
            value: _volume,
            max: 100,
            divisions: 10,
            label: '${_volume.round()}',
            onChanged: (v) => setState(() => _volume = v),
          ),
        ),
        DemoCard(
          title: 'RangeSlider',
          use: 'Price: ₹${_price.start.round()} to ₹${_price.end.round()}',
          interview: 'It uses RangeValues with start and end.',
          child: RangeSlider(
            values: _price,
            max: 1000,
            onChanged: (v) => setState(() => _price = v),
          ),
        ),
        DemoCard(
          title: 'SegmentedButton',
          use: 'Multi-select between a few options.',
          interview: 'Set multiSelectionEnabled to true.',
          child: SegmentedButton<String>(
            multiSelectionEnabled: true,
            segments: const [
              ButtonSegment(value: 'Android', label: Text('Android')),
              ButtonSegment(value: 'iOS', label: Text('iOS')),
              ButtonSegment(value: 'Web', label: Text('Web')),
            ],
            selected: _platforms,
            onSelectionChanged: (v) => setState(() => _platforms = v),
          ),
        ),
      ],
    );
  }
}
