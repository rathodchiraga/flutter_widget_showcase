import 'package:flutter/material.dart';

import 'widgets/explicit_demos.dart';
import 'widgets/implicit_demos.dart';

class AnimationScreen extends StatelessWidget {
  const AnimationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animation Widgets')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(children: [ImplicitDemos(), ExplicitDemos()]),
      ),
    );
  }
}
