import 'package:flutter/material.dart';

import '../../../core/widgets/demo_card.dart';

class FormDemos extends StatefulWidget {
  const FormDemos({super.key});

  @override
  State<FormDemos> createState() => _FormDemosState();
}

class _FormDemosState extends State<FormDemos> {
  final _formKey = GlobalKey<FormState>();
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Form is valid')));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DemoCard(
          title: 'TextField',
          use: 'Plain text input without validation.',
          interview: 'Dispose the TextEditingController you create.',
          child: TextField(
            controller: _search,
            decoration: InputDecoration(
              labelText: 'Type something',
              suffixIcon: IconButton(
                tooltip: 'Clear',
                onPressed: _search.clear,
                icon: const Icon(Icons.clear),
              ),
            ),
          ),
        ),
        DemoCard(
          title: 'Form, TextFormField, FormField, DropdownButtonFormField',
          use: 'Validate several fields together.',
          interview: 'formKey.currentState!.validate() runs all validators.',
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) => v != null && v.contains('@')
                      ? null
                      : 'Enter a valid email',
                ),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Role'),
                  items: const [
                    DropdownMenuItem(value: 'dev', child: Text('Developer')),
                    DropdownMenuItem(value: 'qa', child: Text('Tester')),
                  ],
                  onChanged: (_) {},
                  validator: (v) => v == null ? 'Select a role' : null,
                ),
                FormField<bool>(
                  initialValue: false,
                  validator: (v) => v == true ? null : 'Accept the terms',
                  builder: (field) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckboxListTile(
                        title: const Text('I accept the terms'),
                        value: field.value,
                        onChanged: field.didChange,
                      ),
                      if (field.hasError)
                        Text(
                          field.errorText!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                    ],
                  ),
                ),
                FilledButton(onPressed: _submit, child: const Text('Submit')),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
