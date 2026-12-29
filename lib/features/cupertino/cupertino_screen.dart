import 'package:flutter/cupertino.dart';

import '../../core/widgets/demo_card.dart';

class CupertinoScreen extends StatefulWidget {
  const CupertinoScreen({super.key});

  @override
  State<CupertinoScreen> createState() => _CupertinoScreenState();
}

class _CupertinoScreenState extends State<CupertinoScreen> {
  final _scroll = ScrollController();
  bool _on = true;
  double _value = 0.5;
  int _tab = 0;
  String _picked = 'Dart';
  DateTime _date = DateTime.now();
  Duration _timer = const Duration(minutes: 5);

  static const _languages = ['Dart', 'Swift', 'Kotlin'];

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _alert() {
    showCupertinoDialog<void>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Alert'),
        content: const Text('Continue?'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _sheet() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: const Text('Choose an action'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('Share'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget card(String title, String interview, Widget child) => DemoCard(
      title: title,
      use: 'iOS style widget.',
      interview: interview,
      child: child,
    );

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Cupertino Widgets'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            card(
              'CupertinoPageScaffold & CupertinoNavigationBar',
              'They are the iOS versions of Scaffold and AppBar.',
              const Text('This page uses both.'),
            ),
            card(
              'CupertinoButton',
              'onPressed: null disables it.',
              CupertinoButton.filled(
                onPressed: _alert,
                child: const Text('Button'),
              ),
            ),
            card(
              'CupertinoTextField',
              'It uses placeholder, not InputDecoration.',
              const CupertinoTextField(placeholder: 'Name'),
            ),
            card(
              'CupertinoTextFormFieldRow',
              'Works with Form and validator.',
              Form(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: CupertinoTextFormFieldRow(
                  prefix: const Text('Email'),
                  placeholder: 'you@example.com',
                  validator: (v) =>
                      v != null && v.contains('@') ? null : 'Invalid email',
                ),
              ),
            ),
            card(
              'CupertinoSwitch',
              'Switch.adaptive picks the platform style.',
              CupertinoSwitch(
                value: _on,
                onChanged: (v) => setState(() => _on = v),
              ),
            ),
            card(
              'CupertinoSlider',
              'The default range is 0 to 1.',
              CupertinoSlider(
                value: _value,
                onChanged: (v) => setState(() => _value = v),
              ),
            ),
            card(
              'CupertinoActivityIndicator',
              'The iOS loading spinner.',
              const CupertinoActivityIndicator(radius: 16),
            ),
            card(
              'CupertinoAlertDialog & CupertinoActionSheet',
              'Show them with showCupertinoDialog and '
                  'showCupertinoModalPopup.',
              Wrap(
                children: [
                  CupertinoButton(
                    onPressed: _alert,
                    child: const Text('Alert'),
                  ),
                  CupertinoButton(
                    onPressed: _sheet,
                    child: const Text('Action sheet'),
                  ),
                ],
              ),
            ),
            card(
              'CupertinoTabBar',
              'Usually used inside CupertinoTabScaffold.',
              CupertinoTabBar(
                currentIndex: _tab,
                onTap: (i) => setState(() => _tab = i),
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(CupertinoIcons.home),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(CupertinoIcons.person),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
            card(
              'CupertinoPicker: $_picked',
              'itemExtent sets the height of each row.',
              SizedBox(
                height: 120,
                child: CupertinoPicker(
                  itemExtent: 32,
                  onSelectedItemChanged: (i) =>
                      setState(() => _picked = _languages[i]),
                  children: [
                    for (final item in _languages) Center(child: Text(item)),
                  ],
                ),
              ),
            ),
            card(
              'CupertinoDatePicker: ${_date.day}/${_date.month}/${_date.year}',
              'mode can be date, time or dateAndTime.',
              SizedBox(
                height: 160,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: _date,
                  onDateTimeChanged: (v) => setState(() => _date = v),
                ),
              ),
            ),
            card(
              'CupertinoTimerPicker: ${_timer.inMinutes} min',
              'It returns a Duration.',
              SizedBox(
                height: 160,
                child: CupertinoTimerPicker(
                  mode: CupertinoTimerPickerMode.hm,
                  initialTimerDuration: _timer,
                  onTimerDurationChanged: (v) => setState(() => _timer = v),
                ),
              ),
            ),
            card(
              'CupertinoScrollbar',
              'Share the ScrollController with the list.',
              SizedBox(
                height: 120,
                child: CupertinoScrollbar(
                  controller: _scroll,
                  thumbVisibility: true,
                  child: ListView.builder(
                    controller: _scroll,
                    itemCount: 20,
                    itemBuilder: (_, i) => Text('Row ${i + 1}'),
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
