import 'package:flutter/material.dart';

import 'widgets/choice_demos.dart';
import 'widgets/form_demos.dart';
import 'widgets/search_demos.dart';

class InputFormScreen extends StatelessWidget {
  const InputFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input & Form')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(children: [FormDemos(), ChoiceDemos(), SearchDemos()]),
      ),
    );
  }
}
