import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';

class VisibilityDemos extends StatefulWidget {
  const VisibilityDemos({super.key});

  @override
  State<VisibilityDemos> createState() => _VisibilityDemosState();
}

class _VisibilityDemosState extends State<VisibilityDemos> {
  bool _on = true;
  int _version = 0;
  String _scroll = 'idle';

  Widget _card(String title, String interview, Widget child) => DemoCard(
    title: title,
    use: 'Utility widget.',
    interview: interview,
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    Widget button() =>
        FilledButton(onPressed: () {}, child: const Text('Tap me'));

    return Column(
      children: [
        SwitchListTile(
          title: const Text('Visible / enabled'),
          value: _on,
          onChanged: (v) => setState(() => _on = v),
        ),
        _card(
          'Visibility',
          'By default a hidden child is removed.',
          Visibility(visible: _on, child: const Text('Visible')),
        ),
        _card(
          'Offstage',
          'Laid out but not painted; takes no space.',
          Offstage(offstage: !_on, child: const Text('On stage')),
        ),
        _card(
          'IgnorePointer',
          'Touches pass through to widgets behind.',
          IgnorePointer(ignoring: !_on, child: button()),
        ),
        _card(
          'AbsorbPointer',
          'It takes the touch, so nothing behind gets it.',
          AbsorbPointer(absorbing: !_on, child: button()),
        ),
        _card(
          'TickerMode',
          'Pauses animations below it.',
          TickerMode(enabled: _on, child: const CircularProgressIndicator()),
        ),
        _card(
          'RepaintBoundary',
          'Isolates repainting of a busy child.',
          const RepaintBoundary(child: LinearProgressIndicator()),
        ),
        _card(
          'KeyedSubtree',
          'A new key creates new state: type, then reset.',
          Column(
            children: [
              KeyedSubtree(key: ValueKey(_version), child: const TextField()),
              TextButton(
                onPressed: () => setState(() => _version++),
                child: const Text('Reset'),
              ),
            ],
          ),
        ),
        _card(
          'NotificationListener: $_scroll',
          'Return true to stop the notification bubbling.',
          NotificationListener<ScrollEndNotification>(
            onNotification: (n) {
              setState(
                () => _scroll = 'stopped at ${n.metrics.pixels.round()}',
              );
              return true;
            },
            child: const SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                'Scroll this long line sideways to send a notification to '
                'the listener above it.',
              ),
            ),
          ),
        ),
      ],
    );
  }
}
