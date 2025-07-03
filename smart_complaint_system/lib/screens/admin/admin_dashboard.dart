import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/auth_service.dart';
import '../../services/database_service.dart';

class AdminDashboard extends StatefulWidget {
  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _studentIdController = TextEditingController();
  final AuthService _authService = AuthService();
  final DatabaseService _databaseService = DatabaseService();

  void _addStudent() async {
    if (_formKey.currentState!.validate()) {
      try {
        await _authService.addStudent(
          email: _emailController.text,
          password: _passwordController.text,
          name: _nameController.text,
          studentId: _studentIdController.text,
        );
        Get.snackbar('Success', 'Student added', backgroundColor: Colors.green);
        _emailController.clear();
        _passwordController.clear();
        _nameController.clear();
        _studentIdController.clear();
      } catch (e) {
        Get.snackbar('Error', 'Failed to add student: $e', backgroundColor: Colors.red);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin Dashboard')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(labelText: 'Student Email'),
                    validator: (value) =>
                    value!.isEmpty ? 'Please enter email' : null,
                  ),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(labelText: 'Password'),
                    obscureText: true,
                    validator: (value) =>
                    value!.isEmpty ? 'Please enter password' : null,
                  ),
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(labelText: 'Student Name'),
                    validator: (value) =>
                    value!.isEmpty ? 'Please enter name' : null,
                  ),
                  TextFormField(
                    controller: _studentIdController,
                    decoration: InputDecoration(labelText: 'Student ID'),
                    validator: (value) =>
                    value!.isEmpty ? 'Please enter student ID' : null,
                  ),
                  ElevatedButton(
                    onPressed: _addStudent,
                    child: Text('Add Student'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}