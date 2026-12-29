import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';
import '../buttons_screen.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    void tap(String name) => ButtonsScreen.notify(context, '$name pressed');

    return Column(
      children: [
        DemoCard(
          title: 'ElevatedButton',
          use: 'Raised button to lift an action off a busy surface.',
          interview: 'onPressed: null disables the button.',
          child: ElevatedButton(
            onPressed: () => tap('ElevatedButton'),
            child: const Text('Save'),
          ),
        ),
        DemoCard(
          title: 'FilledButton',
          use: 'Highest emphasis: the main action on a screen.',
          interview: 'Material 3 button, stronger than ElevatedButton.',
          child: FilledButton(
            onPressed: () => tap('FilledButton'),
            child: const Text('Submit'),
          ),
        ),
        DemoCard(
          title: 'FilledButton.tonal',
          use: 'Medium emphasis, softer than FilledButton.',
          interview: 'It is a named constructor, not a separate class.',
          child: FilledButton.tonal(
            onPressed: () => tap('FilledButton.tonal'),
            child: const Text('Next'),
          ),
        ),
        DemoCard(
          title: 'OutlinedButton',
          use: 'Secondary action such as Back or Cancel.',
          interview: 'Style any button with ButtonStyle or styleFrom().',
          child: OutlinedButton(
            onPressed: () => tap('OutlinedButton'),
            child: const Text('Cancel'),
          ),
        ),
        DemoCard(
          title: 'TextButton',
          use: 'Low emphasis, common in dialogs.',
          interview: 'Replaced the old FlatButton.',
          child: TextButton(
            onPressed: () => tap('TextButton'),
            child: const Text('Skip'),
          ),
        ),
        DemoCard(
          title: 'IconButton',
          use: 'Compact icon action.',
          interview: 'Add a tooltip for accessibility.',
          child: IconButton(
            tooltip: 'Like',
            onPressed: () => tap('IconButton'),
            icon: const Icon(Icons.favorite),
          ),
        ),
        DemoCard(
          title: 'CupertinoButton',
          use: 'iOS style button.',
          interview: 'It works inside a MaterialApp too.',
          child: CupertinoButton.filled(
            onPressed: () => tap('CupertinoButton'),
            child: const Text('Continue'),
          ),
        ),
        const DemoCard(
          title: 'FloatingActionButton',
          use: 'Main floating action. See the bottom corner.',
          interview: 'Placed using Scaffold.floatingActionButton.',
          child: Icon(Icons.south_east),
        ),
      ],
    );
  }
}
