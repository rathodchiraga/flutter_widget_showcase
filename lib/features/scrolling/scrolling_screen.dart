import 'package:flutter/material.dart';

import 'demos/grid_demos.dart';
import 'demos/list_demos.dart';
import 'demos/other_demos.dart';

/// Each scrolling widget opens on its own page to avoid nested scrolling.
class ScrollingScreen extends StatelessWidget {
  const ScrollingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final demos = [...listDemos, ...gridDemos, ...otherDemos];

    return Scaffold(
      appBar: AppBar(title: const Text('Scrolling Widgets')),
      body: ListView.builder(
        itemCount: demos.length,
        itemBuilder: (context, index) {
          final demo = demos[index];
          return ListTile(
            title: Text(demo.title),
            subtitle: Text(demo.interview),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => demo.hasOwnScaffold
                    ? demo.body
                    : Scaffold(
                        appBar: AppBar(title: Text(demo.title)),
                        body: demo.body,
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}
