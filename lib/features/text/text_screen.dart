import 'package:flutter/material.dart';

import '../../core/widgets/demo_card.dart';

class TextScreen extends StatefulWidget {
  const TextScreen({super.key});

  @override
  State<TextScreen> createState() => _TextScreenState();
}

class _TextScreenState extends State<TextScreen> {
  bool _highlight = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final base = DefaultTextStyle.of(context).style;

    return Scaffold(
      appBar: AppBar(title: const Text('Text & Typography')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const DemoCard(
            title: 'Text',
            use: 'Show a string with a single style.',
            interview: 'maxLines with overflow controls long text.',
            child: Text(
              'Flutter builds apps for many platforms from one codebase.',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          DemoCard(
            title: 'RichText',
            use: 'Several styles in one paragraph, using TextSpan.',
            interview:
                'It does not use DefaultTextStyle or the system text '
                'scale unless you pass them.',
            child: RichText(
              textScaler: MediaQuery.textScalerOf(context),
              text: TextSpan(
                style: base,
                children: [
                  const TextSpan(text: 'Price: '),
                  TextSpan(
                    text: '₹499',
                    style: TextStyle(
                      color: colors.primary,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const DemoCard(
            title: 'Text.rich',
            use: 'Rich text with the normal Text behaviour.',
            interview:
                'It is a Text constructor that inherits the default '
                'style and text scale.',
            child: Text.rich(
              TextSpan(
                text: 'I agree to the ',
                children: [
                  TextSpan(
                    text: 'Terms',
                    style: TextStyle(decoration: TextDecoration.underline),
                  ),
                ],
              ),
            ),
          ),
          const DemoCard(
            title: 'SelectableText',
            use: 'Text the user can select and copy. Long press to try.',
            interview: 'To make many widgets selectable, use SelectionArea.',
            child: SelectableText('ORDER-2026-00125'),
          ),
          const DemoCard(
            title: 'DefaultTextStyle',
            use: 'Give one style to all Text widgets below it.',
            interview: 'A child Text style is merged over the default style.',
            child: DefaultTextStyle(
              style: TextStyle(color: Colors.teal, fontSize: 16),
              child: Column(
                children: [
                  Text('Inherited style'),
                  Text(
                    'Inherited colour, bold added',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          DemoCard(
            title: 'AnimatedDefaultTextStyle',
            use: 'Animate smoothly between two text styles.',
            interview:
                'An implicit animation: change the style and set a '
                'duration, with no AnimationController.',
            child: Column(
              children: [
                SizedBox(
                  height: 44,
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 300),
                      style: base.copyWith(
                        fontSize: _highlight ? 28 : 16,
                        color: _highlight ? colors.primary : colors.onSurface,
                      ),
                      child: const Text('Animate me'),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => _highlight = !_highlight),
                  child: const Text('Toggle style'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
