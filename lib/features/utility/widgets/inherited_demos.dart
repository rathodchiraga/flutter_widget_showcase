import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';

class _Name extends InheritedWidget {
  const _Name({required this.name, required super.child});

  final String name;

  @override
  bool updateShouldNotify(_Name oldWidget) => name != oldWidget.name;
}

class _Profile extends InheritedModel<String> {
  const _Profile({required this.city, required super.child});

  final String city;

  @override
  bool updateShouldNotify(_Profile oldWidget) => city != oldWidget.city;

  @override
  bool updateShouldNotifyDependent(
    _Profile oldWidget,
    Set<String> dependencies,
  ) => dependencies.contains('city') && city != oldWidget.city;
}

class _Count extends InheritedNotifier<ValueNotifier<int>> {
  const _Count({required super.notifier, required super.child});
}

class InheritedDemos extends StatefulWidget {
  const InheritedDemos({super.key});

  @override
  State<InheritedDemos> createState() => _InheritedDemosState();
}

class _InheritedDemosState extends State<InheritedDemos> {
  final _count = ValueNotifier<int>(0);

  @override
  void dispose() {
    _count.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DemoCard(
          title: 'InheritedWidget',
          use: 'Pass data down without constructor arguments.',
          interview: 'Theme.of(context) works this way.',
          child: _Name(
            name: 'Flutter',
            child: Builder(
              builder: (context) => Text(
                context.dependOnInheritedWidgetOfExactType<_Name>()!.name,
              ),
            ),
          ),
        ),
        DemoCard(
          title: 'InheritedModel',
          use: 'Depend on only one part, called an aspect.',
          interview: 'It reduces unnecessary rebuilds.',
          child: _Profile(
            city: 'Jamnagar',
            child: Builder(
              builder: (context) => Text(
                InheritedModel.inheritFrom<_Profile>(
                  context,
                  aspect: 'city',
                )!.city,
              ),
            ),
          ),
        ),
        DemoCard(
          title: 'InheritedNotifier',
          use: 'Rebuild dependents when a Listenable changes.',
          interview: 'It combines InheritedWidget with a notifier.',
          child: _Count(
            notifier: _count,
            child: Builder(
              builder: (context) {
                final count = context
                    .dependOnInheritedWidgetOfExactType<_Count>()!
                    .notifier!;
                return TextButton(
                  onPressed: () => count.value++,
                  child: Text('Count: ${count.value}'),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
