import 'package:flutter/material.dart';

import '../../core/theme/theme_controller.dart';
import '../../data/category_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final query = _query.trim().toLowerCase();
    final results = categories
        .where((c) => c.title.toLowerCase().contains(query))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Widget Showcase'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Day mode' : 'Night mode',
            onPressed: () =>
                themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search category',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? const Center(child: Text('No category found'))
                : ListView.separated(
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = results[index];
                      final builder = item.builder;
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text('${categories.indexOf(item) + 1}'),
                        ),
                        title: Text(item.title),
                        subtitle: builder == null
                            ? const Text('Coming soon')
                            : null,
                        enabled: builder != null,
                        trailing: const Icon(Icons.chevron_right),
                        onTap: builder == null
                            ? null
                            : () => Navigator.push(
                                context,
                                MaterialPageRoute<void>(builder: builder),
                              ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
