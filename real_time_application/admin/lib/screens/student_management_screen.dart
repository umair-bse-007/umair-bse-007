import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:excel/excel.dart';

class StudentManagementScreen extends StatefulWidget {
  const StudentManagementScreen({super.key});

  @override
  _StudentManagementScreenState createState() => _StudentManagementScreenState();
}

class _StudentManagementScreenState extends State<StudentManagementScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final supabase = Supabase.instance.client;

  Future<void> _addStudent() async {
    try {
      final response = await supabase.auth.signUp(
        email: _emailController.text,
        password: _passwordController.text,
        data: {'name': _nameController.text, 'role': 'student'},
      );
      if (response.user != null) {
        await supabase.from('users').insert({
          'id': response.user!.id,
          'name': _nameController.text,
          'email': _emailController.text,
          'password': _passwordController.text,
          'role': 'student',
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Student added successfully')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _uploadExcel() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xls'],
    );
    if (result != null) {
      try {
        var bytes = result.files.single.bytes;
        var excel = Excel.decodeBytes(bytes!);
        for (var row in excel['Sheet1'].rows.skip(1)) {
          final name = row[0]?.value.toString();
          final email = row[1]?.value.toString();
          final password = 'default123'; // Generate random in production
          final response = await supabase.auth.signUp(
            email: email!,
            password: password,
            data: {'name': name, 'role': 'student'},
          );
          if (response.user != null) {
            await supabase.from('users').insert({
              'id': response.user!.id,
              'name': name,
              'email': email,
              'password': password,
              'role': 'student',
            });
          }
        }
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Students uploaded successfully')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Student')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _addStudent,
              child: const Text('Add Student'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _uploadExcel,
              child: const Text('Upload Excel'),
            ),
          ],
        ),
      ),
    );
  }
}