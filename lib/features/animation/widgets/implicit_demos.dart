import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';
import '../../layout/widgets/demo_box.dart';

class ImplicitDemos extends StatefulWidget {
  const ImplicitDemos({super.key});

  @override
  State<ImplicitDemos> createState() => _ImplicitDemosState();
}

class _ImplicitDemosState extends State<ImplicitDemos> {
  static const _time = Duration(milliseconds: 500);
  bool _on = false;

  Widget _card(String title, String interview, Widget child) => DemoCard(
    title: title,
    use: 'Implicit animation.',
    interview: interview,
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    const box = DemoBox('Box');
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        FilledButton(
          onPressed: () => setState(() => _on = !_on),
          child: const Text('Toggle implicit animations'),
        ),
        const SizedBox(height: 12),
        _card(
          'AnimatedContainer',
          'Animates size, colour and decoration changes.',
          AnimatedContainer(
            duration: _time,
            width: _on ? 200 : 80,
            height: 50,
            color: _on ? colors.primary : colors.tertiary,
          ),
        ),
        _card(
          'AnimatedOpacity',
          'At opacity 0 the child still takes space.',
          AnimatedOpacity(duration: _time, opacity: _on ? 0.2 : 1, child: box),
        ),
        _card(
          'AnimatedPadding',
          'Animates a change in padding.',
          AnimatedPadding(
            duration: _time,
            padding: EdgeInsets.all(_on ? 24 : 0),
            child: box,
          ),
        ),
        _card(
          'AnimatedAlign',
          'Animates a change in alignment.',
          AnimatedAlign(
            duration: _time,
            heightFactor: 1,
            alignment: _on ? Alignment.centerRight : Alignment.centerLeft,
            child: box,
          ),
        ),
        _card(
          'AnimatedPositioned',
          'Works only inside a Stack.',
          SizedBox(
            width: 220,
            height: 60,
            child: Stack(
              children: [
                AnimatedPositioned(
                  duration: _time,
                  left: _on ? 160 : 0,
                  top: 10,
                  child: box,
                ),
              ],
            ),
          ),
        ),
        _card(
          'AnimatedScale',
          'Scales the painting, not the layout size.',
          AnimatedScale(duration: _time, scale: _on ? 1.5 : 1, child: box),
        ),
        _card(
          'AnimatedRotation',
          'turns: 0.5 means 180 degrees.',
          AnimatedRotation(duration: _time, turns: _on ? 0.5 : 0, child: box),
        ),
        _card(
          'AnimatedSize',
          'Follows the size of its child.',
          AnimatedSize(
            duration: _time,
            child: DemoBox('Size', width: _on ? 180 : 70, height: 50),
          ),
        ),
        _card(
          'AnimatedSwitcher',
          'Children of the same type need different keys.',
          AnimatedSwitcher(
            duration: _time,
            child: Text(_on ? 'Second' : 'First', key: ValueKey(_on)),
          ),
        ),
        _card(
          'AnimatedCrossFade',
          'Fades between exactly two children.',
          AnimatedCrossFade(
            duration: _time,
            crossFadeState: _on
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: const Icon(Icons.light_mode, size: 48),
            secondChild: const Icon(Icons.dark_mode, size: 48),
          ),
        ),
      ],
    );
  }
}
