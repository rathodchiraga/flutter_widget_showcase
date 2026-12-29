import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';

class SearchDemos extends StatelessWidget {
  const SearchDemos({super.key});

  static const _words = ['Dart', 'Flutter', 'Firebase', 'Figma', 'Git'];

  static Iterable<String> _match(String query) =>
      _words.where((word) => word.toLowerCase().contains(query.toLowerCase()));

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DemoCard(
          title: 'Autocomplete',
          use: 'Suggest values while typing.',
          interview: 'optionsBuilder returns the matching options.',
          child: Autocomplete<String>(
            optionsBuilder: (value) => _match(value.text),
          ),
        ),
        const DemoCard(
          title: 'SearchBar',
          use: 'Material 3 search field.',
          interview: 'It has no suggestion view of its own.',
          child: SearchBar(hintText: 'Search', leading: Icon(Icons.search)),
        ),
        DemoCard(
          title: 'SearchAnchor',
          use: 'Search bar that opens a suggestion view.',
          interview: 'closeView() closes it and fills in the text.',
          child: SearchAnchor.bar(
            barHintText: 'Search skills',
            suggestionsBuilder: (context, controller) => [
              for (final word in _match(controller.text))
                ListTile(
                  title: Text(word),
                  onTap: () => controller.closeView(word),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
