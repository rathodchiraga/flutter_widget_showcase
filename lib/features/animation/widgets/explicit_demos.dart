import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';
import '../../layout/widgets/demo_box.dart';

class ExplicitDemos extends StatefulWidget {
  const ExplicitDemos({super.key});

  @override
  State<ExplicitDemos> createState() => _ExplicitDemosState();
}

class _ExplicitDemosState extends State<ExplicitDemos>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
    value: 1,
  );

  late final Animation<Offset> _slide = Tween(
    begin: const Offset(-1, 0),
    end: Offset.zero,
  ).animate(_controller);

  late final Animation<Alignment> _align = AlignmentTween(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  ).animate(_controller);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _card(String title, String interview, Widget child) => DemoCard(
    title: title,
    use: 'Explicit animation.',
    interview: interview,
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    const box = DemoBox('Box');

    return Column(
      children: [
        FilledButton(
          onPressed: () => _controller.forward(from: 0),
          child: const Text('Play explicit animations'),
        ),
        const SizedBox(height: 12),
        _card(
          'FadeTransition',
          'Driven by an Animation<double>.',
          FadeTransition(opacity: _controller, child: box),
        ),
        _card(
          'ScaleTransition',
          'Takes its value from scale.',
          ScaleTransition(scale: _controller, child: box),
        ),
        _card(
          'SlideTransition',
          'Offset is a fraction of the child size.',
          SlideTransition(position: _slide, child: box),
        ),
        _card(
          'RotationTransition',
          'A value of 1 is one full turn.',
          RotationTransition(turns: _controller, child: box),
        ),
        _card(
          'SizeTransition',
          'Clips and reveals along one axis.',
          SizeTransition(sizeFactor: _controller, child: box),
        ),
        _card(
          'AlignTransition',
          'Animated version of Align.',
          AlignTransition(alignment: _align, heightFactor: 1, child: box),
        ),
        _card(
          'AnimatedBuilder',
          'Pass static widgets as child to avoid rebuilding them.',
          AnimatedBuilder(
            animation: _controller,
            child: box,
            builder: (context, child) => Transform.translate(
              offset: Offset(0, 20 * (1 - _controller.value)),
              child: child,
            ),
          ),
        ),
        _card(
          'Hero',
          'Both routes must use the same unique tag. Tap the logo.',
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const _HeroPage()),
            ),
            child: const Hero(tag: 'logo', child: FlutterLogo(size: 64)),
          ),
        ),
      ],
    );
  }
}

class _HeroPage extends StatelessWidget {
  const _HeroPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero')),
      body: const Center(
        child: Hero(tag: 'logo', child: FlutterLogo(size: 220)),
      ),
    );
  }
}
