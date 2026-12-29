import 'package:flutter/material.dart';

import 'widgets/action_buttons.dart';
import 'widgets/selection_buttons.dart';

class ButtonsScreen extends StatelessWidget {
  const ButtonsScreen({super.key});

  static void notify(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Button Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [ActionButtons(), SelectionButtons()],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'FloatingActionButton',
        onPressed: () => notify(context, 'FloatingActionButton pressed'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
