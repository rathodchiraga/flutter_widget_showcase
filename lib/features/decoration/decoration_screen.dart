import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../core/widgets/demo_card.dart';
import '../layout/widgets/demo_box.dart';

class DecorationScreen extends StatelessWidget {
  const DecorationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const logo = FlutterLogo(size: 80);
    const gradient = LinearGradient(colors: [Colors.indigo, Colors.teal]);

    Widget card(String title, String use, String interview, Widget child) =>
        DemoCard(title: title, use: use, interview: interview, child: child);

    return Scaffold(
      appBar: AppBar(title: const Text('Styling & Decoration')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          card(
            'DecoratedBox',
            'Paint a decoration around a child.',
            'It adds no padding or size, unlike Container.',
            const DecoratedBox(
              decoration: BoxDecoration(gradient: gradient),
              child: SizedBox(width: 160, height: 60),
            ),
          ),
          card(
            'BoxDecoration & BoxShadow',
            'Colour, border, radius and shadow.',
            'BoxShadow has blurRadius, spreadRadius and offset.',
            Container(
              width: 160,
              height: 60,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
            ),
          ),
          card(
            'ShapeDecoration',
            'Decorate with any ShapeBorder.',
            'Use it for stadium, star and other shapes.',
            Container(
              width: 160,
              height: 50,
              decoration: ShapeDecoration(
                color: colors.tertiaryContainer,
                shape: const StadiumBorder(side: BorderSide(width: 2)),
              ),
            ),
          ),
          card(
            'ClipRRect',
            'Clip with rounded corners.',
            'Clipping has a rendering cost.',
            ClipRRect(borderRadius: BorderRadius.circular(32), child: logo),
          ),
          card(
            'ClipOval',
            'Clip to a circle or oval.',
            'A square child gives a circle.',
            const ClipOval(child: DemoBox('Oval', width: 100, height: 100)),
          ),
          card(
            'ClipPath',
            'Clip to a custom path.',
            'Write a CustomClipper<Path> and override getClip.',
            ClipPath(
              clipper: _TriangleClipper(),
              child: const DemoBox('', width: 120, height: 90),
            ),
          ),
          card(
            'Opacity',
            'Make a child transparent.',
            'For animation prefer AnimatedOpacity or FadeTransition.',
            const Opacity(opacity: 0.4, child: logo),
          ),
          card(
            'Transform',
            'Rotate, scale or move at paint time.',
            'It does not change the layout size.',
            Transform.rotate(angle: 0.3, child: const DemoBox('Rotated')),
          ),
          card(
            'RotatedBox',
            'Rotate in quarter turns.',
            'It rotates before layout, so size changes too.',
            const RotatedBox(quarterTurns: 1, child: DemoBox('Vertical')),
          ),
          card(
            'ColorFiltered',
            'Apply a colour filter to a child.',
            'BlendMode decides how the colours mix.',
            const ColorFiltered(
              colorFilter: ColorFilter.mode(Colors.grey, BlendMode.saturation),
              child: logo,
            ),
          ),
          card(
            'ShaderMask',
            'Apply a shader, such as gradient text.',
            'BlendMode.srcIn paints the gradient inside the text.',
            ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: gradient.createShader,
              child: const Text(
                'Gradient',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          card(
            'BackdropFilter',
            'Blur what is behind a widget.',
            'Clip it, or the blur can spread too far.',
            Stack(
              alignment: Alignment.center,
              children: [
                const FlutterLogo(size: 140),
                ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: const SizedBox(
                      width: 140,
                      height: 60,
                      child: Center(child: Text('Frosted')),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..moveTo(size.width / 2, 0)
    ..lineTo(size.width, size.height)
    ..lineTo(0, size.height)
    ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
