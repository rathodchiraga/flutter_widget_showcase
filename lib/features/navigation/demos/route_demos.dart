import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(padding: const EdgeInsets.all(16), child: Text(text)),
    );
  }
}

class NavigatorDemo extends StatefulWidget {
  const NavigatorDemo({super.key});

  @override
  State<NavigatorDemo> createState() => _NavigatorDemoState();
}

class _NavigatorDemoState extends State<NavigatorDemo> {
  String _result = 'none';

  Future<void> _open() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Second page')),
          body: Center(
            child: FilledButton(
              onPressed: () => Navigator.pop(context, 'OK'),
              child: const Text('Return OK'),
            ),
          ),
        ),
      ),
    );
    if (mounted) setState(() => _result = result ?? 'none');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigator')),
      body: Center(
        child: FilledButton(
          onPressed: _open,
          child: Text('Open page (result: $_result)'),
        ),
      ),
    );
  }
}

class PopScopeDemo extends StatefulWidget {
  const PopScopeDemo({super.key});

  @override
  State<PopScopeDemo> createState() => _PopScopeDemoState();
}

class _PopScopeDemoState extends State<PopScopeDemo> {
  bool _canPop = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _canPop,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Turn the switch on to go back')),
        );
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('PopScope')),
        body: SwitchListTile(
          title: const Text('Allow back'),
          value: _canPop,
          onChanged: (v) => setState(() => _canPop = v),
        ),
      ),
    );
  }
}
