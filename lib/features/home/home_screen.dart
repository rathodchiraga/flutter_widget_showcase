import 'package:flutter/material.dart';

import '../../data/category_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Widget Showcase')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];
          final builder = item.builder;
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(item.title),
              subtitle: builder == null ? const Text('Coming soon') : null,
              enabled: builder != null,
              trailing: const Icon(Icons.chevron_right),
              onTap: builder == null
                  ? null
                  : () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(builder: builder),
                      ),
            ),
          );
        },
      ),
    );
  }
}
