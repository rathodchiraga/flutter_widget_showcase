import 'package:flutter/material.dart';

import '../../core/widgets/state_views.dart';

class StarterScreen extends StatelessWidget {
  const StarterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Project Starter'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Login'),
              Tab(text: 'Loading'),
              Tab(text: 'Empty'),
              Tab(text: 'Error'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            const _LoginForm(),
            const LoadingView(),
            const MessageView(icon: Icons.inbox, message: 'No data yet'),
            MessageView(
              icon: Icons.error_outline,
              message: 'Something went wrong',
              onRetry: () => ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Retrying'))),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final _key = GlobalKey<FormState>();
  bool _hidden = true;

  void _login() {
    if (!_key.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo only: add your API call here')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _key,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            decoration: const InputDecoration(labelText: 'Email'),
            keyboardType: TextInputType.emailAddress,
            validator: (v) =>
                v != null && v.contains('@') ? null : 'Enter a valid email',
          ),
          TextFormField(
            obscureText: _hidden,
            decoration: InputDecoration(
              labelText: 'Password',
              suffixIcon: IconButton(
                tooltip: _hidden ? 'Show password' : 'Hide password',
                onPressed: () => setState(() => _hidden = !_hidden),
                icon: Icon(_hidden ? Icons.visibility : Icons.visibility_off),
              ),
            ),
            validator: (v) =>
                (v?.length ?? 0) >= 8 ? null : 'Use at least 8 characters',
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _login, child: const Text('Log in')),
        ],
      ),
    );
  }
}
