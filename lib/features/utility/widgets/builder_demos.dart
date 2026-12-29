import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';

class BuilderDemos extends StatefulWidget {
  const BuilderDemos({super.key});

  @override
  State<BuilderDemos> createState() => _BuilderDemosState();
}

class _BuilderDemosState extends State<BuilderDemos> {
  final _counter = ValueNotifier<int>(0);
  late final Future<String> _future = Future.delayed(
    const Duration(seconds: 1),
    () => 'Data loaded',
  );
  late final Stream<int> _stream = Stream.periodic(
    const Duration(seconds: 1),
    (i) => i + 1,
  );

  @override
  void dispose() {
    _counter.dispose();
    super.dispose();
  }

  Widget _card(String title, String interview, Widget child) => DemoCard(
    title: title,
    use: 'Rebuild only the part that needs it.',
    interview: interview,
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    var local = 0;

    return Column(
      children: [
        FilledButton(
          onPressed: () => _counter.value++,
          child: const Text('Increase counter'),
        ),
        const SizedBox(height: 12),
        _card(
          'Builder',
          'It gives a new BuildContext below the parent.',
          Builder(
            builder: (context) =>
                Text('Width: ${MediaQuery.sizeOf(context).width.round()}'),
          ),
        ),
        _card(
          'StatefulBuilder',
          'Local state, often used inside dialogs.',
          StatefulBuilder(
            builder: (context, setLocal) => TextButton(
              onPressed: () => setLocal(() => local++),
              child: Text('Local count: $local'),
            ),
          ),
        ),
        _card(
          'ValueListenableBuilder',
          'Listens to one ValueListenable.',
          ValueListenableBuilder<int>(
            valueListenable: _counter,
            builder: (_, value, _) => Text('Counter: $value'),
          ),
        ),
        _card(
          'ListenableBuilder',
          'Works with any Listenable, such as ChangeNotifier.',
          ListenableBuilder(
            listenable: _counter,
            builder: (_, _) => Text('Counter: ${_counter.value}'),
          ),
        ),
        _card(
          'AnimatedBuilder',
          'Like ListenableBuilder, named for animations.',
          AnimatedBuilder(
            animation: _counter,
            builder: (_, _) => Text('Counter: ${_counter.value}'),
          ),
        ),
        _card(
          'FutureBuilder',
          'Create the future once, not inside build.',
          FutureBuilder<String>(
            future: _future,
            builder: (_, snapshot) => snapshot.hasData
                ? Text(snapshot.data!)
                : const CircularProgressIndicator(),
          ),
        ),
        _card(
          'StreamBuilder',
          'A future gives one value; a stream gives many.',
          StreamBuilder<int>(
            stream: _stream,
            builder: (_, snapshot) => Text('Seconds: ${snapshot.data ?? 0}'),
          ),
        ),
      ],
    );
  }
}
