import 'package:flutter/material.dart';

class SiPage extends StatefulWidget {
  const SiPage({super.key});

  @override
  State<SiPage> createState() => _SiPageState();
}

class _SiPageState extends State<SiPage> {
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  double _interest = 0;
  double _amount = 0;

  void _calculate() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final principal = double.parse(_principalController.text.trim());
    final rate = double.parse(_rateController.text.trim());
    final time = double.parse(_timeController.text.trim());

    setState(() {
      _interest = principal * rate * time / 100;
      _amount = principal + _interest;
    });
  }

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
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
                controller: _principalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Principal',
                  border: OutlineInputBorder(),
                ),
                validator: _requiredNumber,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _rateController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Rate (%) per year',
                  border: OutlineInputBorder(),
                ),
                validator: _requiredNumber,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _timeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Time (years)',
                  border: OutlineInputBorder(),
                ),
                validator: _requiredNumber,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _calculate,
                child: const Text('Calculate'),
              ),
              const SizedBox(height: 20),
              Text(
                'Simple Interest: ${_interest.toStringAsFixed(2)}\n'
                'Total Amount: ${_amount.toStringAsFixed(2)}',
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

  static String? _requiredNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a value';
    }
    if (double.tryParse(value.trim()) == null) {
      return 'Please enter a valid number';
    }
    return null;
  }
}
