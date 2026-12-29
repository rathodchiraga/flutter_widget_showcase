import 'package:flutter/material.dart';

import '../../core/widgets/demo_card.dart';

class StateManagementScreen extends StatefulWidget {
  const StateManagementScreen({super.key});

  @override
  State<StateManagementScreen> createState() => _StateManagementScreenState();
}

class _StateManagementScreenState extends State<StateManagementScreen> {
  int _count = 0;
  final _notifier = ValueNotifier<int>(0);
  final _shared = ValueNotifier<int>(0);

  @override
  void dispose() {
    _notifier.dispose();
    _shared.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('State Management')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          DemoCard(
            title: 'setState',
            use: 'State used by one widget.',
            interview: 'It rebuilds this whole State widget.',
            child: FilledButton(
              onPressed: () => setState(() => _count++),
              child: Text('Count: $_count'),
            ),
          ),
          DemoCard(
            title: 'ValueNotifier',
            use: 'Rebuild only the listening part.',
            interview: 'Dispose the notifier you create.',
            child: ValueListenableBuilder<int>(
              valueListenable: _notifier,
              builder: (_, value, _) => FilledButton(
                onPressed: () => _notifier.value++,
                child: Text('Count: $value'),
              ),
            ),
          ),
          DemoCard(
            title: 'InheritedNotifier',
            use: 'Share state with widgets deep in the tree.',
            interview: 'Provider is built on InheritedWidget.',
            child: _CounterScope(
              notifier: _shared,
              child: const _CounterButton(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CounterScope extends InheritedNotifier<ValueNotifier<int>> {
  const _CounterScope({required super.notifier, required super.child});

  static ValueNotifier<int> of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_CounterScope>()!.notifier!;
}

class _CounterButton extends StatelessWidget {
  const _CounterButton();

  @override
  Widget build(BuildContext context) {
    final counter = _CounterScope.of(context);
    return FilledButton(
      onPressed: () => counter.value++,
      child: Text('Count: ${counter.value}'),
    );
  }
}
