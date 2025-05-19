import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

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
    if (mounted) {
      setState(() {
        _students = response as List<Map<String, dynamic>>;
      });
    }
  }

  Future<void> _assignTask() async {
    try {
      await supabase.from('tasks').insert({
        'student_id': _selectedStudentId,
        'title': _titleController.text,
        'description': _descriptionController.text,
        'status': 'pending',
      });
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Task assigned successfully')),
        );
      }
      _titleController.clear();
      _descriptionController.clear();
      setState(() {
        _selectedStudentId = null;
      });
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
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
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: 'Select Student',
                prefixIcon: const Icon(Icons.person),
                filled: true,
                fillColor: const Color(0xFF374151),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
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
            ).animate().slideX(duration: 500.ms, begin: -0.2),
            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Task Title',
                prefixIcon: Icon(Icons.title),
              ),
            ).animate().slideX(duration: 500.ms, begin: -0.2, delay: 100.ms),
            const SizedBox(height: 12),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                prefixIcon: Icon(Icons.description),
              ),
            ).animate().slideX(duration: 500.ms, begin: -0.2, delay: 200.ms),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E3A8A), Color(0xFF06B6D4)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ElevatedButton(
                onPressed: _assignTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Assign Task', style: TextStyle(fontSize: 16)),
              ),
            ).animate().scale(duration: 500.ms, delay: 300.ms),
          ],
        ),
      ),
    );
  }
}