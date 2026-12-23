import 'package:flutter/material.dart';

class StdDetailsPage extends StatefulWidget {
  const StdDetailsPage({super.key});

  @override
  State<StdDetailsPage> createState() => _StdDetailsPageState();
}

class _StdDetailsPageState extends State<StdDetailsPage> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  String _gender = 'Male';
  String? _department;
  final _departments = ['Computing', 'AI', 'Cyber Security'];

  void _displayDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OutputPage(
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          gender: _gender,
          department: _department ?? 'Not selected',
        ),
      ),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _firstNameController,
              decoration: const InputDecoration(
                labelText: 'First name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _lastNameController,
              decoration: const InputDecoration(
                labelText: 'Last name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            RadioGroup<String>(
              groupValue: _gender,
              onChanged: (value) {
                if (value != null) setState(() => _gender = value);
              },
              child: Column(
                children: [
                  for (final gender in ['Male', 'Female', 'Other'])
                    RadioListTile<String>(title: Text(gender), value: gender),
                ],
              ),
            ),
            DropdownButtonFormField<String>(
              initialValue: _department,
              decoration: const InputDecoration(
                labelText: 'Department',
                border: OutlineInputBorder(),
              ),
              items: _departments
                  .map(
                    (department) => DropdownMenuItem(
                      value: department,
                      child: Text(department),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _department = value),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _displayDetails,
              child: const Text('Display Details'),
            ),
          ],
        ),
      ),
    );
  }
}

class OutputPage extends StatelessWidget {
  const OutputPage({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.department,
  });

  final String firstName;
  final String lastName;
  final String gender;
  final String department;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Name: $firstName $lastName'),
                const SizedBox(height: 8),
                Text('Gender: $gender'),
                const SizedBox(height: 8),
                Text('Department: $department'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
