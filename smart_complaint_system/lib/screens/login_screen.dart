import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';
import 'student/student_dashboard.dart';
import 'advisor/advisor_dashboard.dart';
import 'hod/hod_dashboard.dart';
import 'admin/admin_dashboard.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isStudent = true;
  bool _isPasswordVisible = false;
  final AuthService _authService = AuthService();

  void _login() async {
    if (_formKey.currentState!.validate()) {
      var user;
      if (_isStudent) {
        user = await _authService.loginStudent(
            _idController.text, _passwordController.text);
      } else {
        user = await _authService.loginAdminAdvisorHod(
            _idController.text, _passwordController.text);
      }
      if (user != null) {
        if (user.role == 'student') {
          Get.to(() => StudentDashboard());
        } else if (user.role == 'advisor') {
          Get.to(() => AdvisorDashboard());
        } else if (user.role == 'hod') {
          Get.to(() => HodDashboard());
        } else if (user.role == 'admin') {
          Get.to(() => AdminDashboard());
        }
      } else {
        Get.snackbar('Error', 'Invalid credentials', backgroundColor: Colors.red);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Smart Complaint System')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _idController,
                decoration: InputDecoration(
                    labelText: _isStudent ? 'Student ID' : 'Email'),
                validator: (value) =>
                value!.isEmpty ? 'Please enter ID/Email' : null,
              ),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: IconButton(
                    icon: Icon(_isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
                obscureText: !_isPasswordVisible,
                validator: (value) =>
                value!.isEmpty ? 'Please enter password' : null,
              ),
              SwitchListTile(
                title: Text('Login as Student'),
                value: _isStudent,
                onChanged: (value) {
                  setState(() {
                    _isStudent = value;
                  });
                },
              ),
              ElevatedButton(
                onPressed: _login,
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}