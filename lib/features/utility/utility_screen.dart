import 'package:flutter/material.dart';

import 'widgets/builder_demos.dart';
import 'widgets/inherited_demos.dart';
import 'widgets/visibility_demos.dart';

class UtilityScreen extends StatelessWidget {
  const UtilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('State & Utility')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [BuilderDemos(), InheritedDemos(), VisibilityDemos()],
        ),
      ),
    );
  }
}
