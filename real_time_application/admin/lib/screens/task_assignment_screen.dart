import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TaskAssignmentScreen extends StatefulWidget {
  const TaskAssignmentScreen({super.key});

  @override
  _TaskAssignmentScreenState createState() => _TaskAssignmentScreenState();
}

class _TaskAssignmentScreenState extends State<TaskAssignmentScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _selectedStudentId;
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> _students = [];

  @override
  void initState() {
    super.initState();
    _fetchStudents();
  }

  Future<void> _fetchStudents() async {
    final response = await supabase
        .from('users')
        .select()
        .eq('role', 'student');
    setState(() {
      _students = response as List<Map<String, dynamic>>;
    });
  }

  Future<void> _assignTask() async {
    try {
      await supabase.from('tasks').insert({
        'student_id': _selectedStudentId,
        'title': _titleController.text,
        'description': _descriptionController.text,
        'status': 'pending',
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task assigned successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Assign Task')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButton<String>(
              hint: const Text('Select Student'),
              value: _selectedStudentId,
              onChanged: (value) {
                setState(() {
                  _selectedStudentId = value;
                });
              },
              items: _students
                  .map<DropdownMenuItem<String>>((student) => DropdownMenuItem<String>(
                value: student['id'] as String,
                child: Text(student['name']),
              ))
                  .toList(),

            ),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Task Title'),
            ),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _assignTask,
              child: const Text('Assign Task'),
            ),
          ],
        ),
      ),
    );
  }
}