import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/widgets/demo_card.dart';

class _AddIntent extends Intent {
  const _AddIntent();
}

class AccessibilityScreen extends StatefulWidget {
  const AccessibilityScreen({super.key});

  @override
  State<AccessibilityScreen> createState() => _AccessibilityScreenState();
}

class _AccessibilityScreenState extends State<AccessibilityScreen> {
  bool _focused = false;
  int _count = 0;

  Widget _card(String title, String interview, Widget child) => DemoCard(
    title: title,
    use: 'Try with TalkBack, VoiceOver or a keyboard.',
    interview: interview,
    child: child,
  );

  Widget _button(String label) =>
      OutlinedButton(onPressed: () {}, child: Text(label));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accessibility')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            _card(
              'Semantics',
              'It describes a widget to screen readers.',
              Semantics(
                label: 'Rating 4 out of 5',
                excludeSemantics: true,
                child: const Text('★★★★☆'),
              ),
            ),
            _card(
              'MergeSemantics',
              'Reads several widgets as one item.',
              const MergeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Icon(Icons.mail), Text(' 3 new messages')],
                ),
              ),
            ),
            _card(
              'ExcludeSemantics',
              'Hides decoration from screen readers.',
              const ExcludeSemantics(child: Icon(Icons.auto_awesome)),
            ),
            _card(
              'ExcludeFocus',
              'Keyboard focus skips its children.',
              ExcludeFocus(child: _button('Not focusable')),
            ),
            _card(
              'Focus',
              'onFocusChange reports focus. Tap the field.',
              Focus(
                onFocusChange: (v) => setState(() => _focused = v),
                child: TextField(
                  decoration: InputDecoration(
                    labelText: _focused ? 'Focused' : 'Not focused',
                  ),
                ),
              ),
            ),
            _card(
              'FocusScope & FocusTraversalGroup',
              'A scope groups focus; a group controls Tab order.',
              FocusScope(
                child: FocusTraversalGroup(
                  child: Wrap(
                    spacing: 8,
                    children: [_button('First'), _button('Second')],
                  ),
                ),
              ),
            ),
            _card(
              'Shortcuts',
              'Keys map to an Intent, and Actions handles it.',
              Shortcuts(
                shortcuts: const {
                  SingleActivator(LogicalKeyboardKey.keyA): _AddIntent(),
                },
                child: Actions(
                  actions: {
                    _AddIntent: CallbackAction<_AddIntent>(
                      onInvoke: (_) => setState(() => _count++),
                    ),
                  },
                  child: Builder(
                    builder: (context) => Focus(
                      child: Builder(
                        builder: (context) => OutlinedButton(
                          onPressed: Focus.of(context).requestFocus,
                          child: Text('Tap, then press A: $_count'),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
