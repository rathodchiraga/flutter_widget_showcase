import 'package:flutter/material.dart';

/// Coloured box that makes layout size and position visible.
class DemoBox extends StatelessWidget {
  const DemoBox(this.label, {super.key, this.width, this.height});

  final String label;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(8),
      color: colors.primaryContainer,
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(label, style: TextStyle(color: colors.onPrimaryContainer)),
      ),
    );
  }
}
