import 'package:flutter/material.dart';

class ArPage extends StatefulWidget {
  const ArPage({super.key});

  @override
  State<ArPage> createState() => _ArPageState();
}

class _ArPageState extends State<ArPage> {
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _result = '';

  void _calculate(String operation) {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final first = double.parse(_firstController.text.trim());
    final second = double.parse(_secondController.text.trim());

    setState(() {
      switch (operation) {
        case '+':
          _result = '${first + second}';
          break;
        case '-':
          _result = '${first - second}';
          break;
        case '*':
          _result = '${first * second}';
          break;
        case '/':
          _result = second == 0 ? 'Cannot divide by zero' : '${first / second}';
          break;
      }
    });
  }

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _firstController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'First number',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter first number';
                  }
                  if (double.tryParse(value.trim()) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _secondController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Second number',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter second number';
                  }
                  if (double.tryParse(value.trim()) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.spaceEvenly,
                spacing: 8,
                children: [
                  for (final operation in ['+', '-', '*', '/'])
                    FilledButton(
                      onPressed: () => _calculate(operation),
                      child: Text(operation),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                _result.isEmpty ? 'Result: —' : 'Result: $_result',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
