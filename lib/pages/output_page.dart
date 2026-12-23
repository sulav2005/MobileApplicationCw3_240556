import 'package:flutter/material.dart';

class OutputPage extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String gender;
  final String department;

  const new({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.department,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Output Page")),
      body: Column(
        children: [
          Text("First name : $firstName"),
          Text("First name : $lastName"),
          Text("First name : $gender"),
          Text("First name : $department"),
        ],
      ),
    );
  }
}
