import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TaskAssignmentScreen extends StatefulWidget {
  const TaskAssignmentScreen({Key? key}) : super(key: key);

  @override
  _TaskAssignmentScreenState createState() => _TaskAssignmentScreenState();
}

class _TaskAssignmentScreenState extends State<TaskAssignmentScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _assignmentType = 'single'; // single, multiple, all
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> _students = [];
  List<String> _selectedStudents = [];

  @override
  void initState() {
    super.initState();
    _fetchStudents();
  }

  Future<void> _fetchStudents() async {
    try {
      final response = await supabase.from('users').select().eq('role', 'student');
      if (mounted) {
        setState(() {
          _students = response as List<Map<String, dynamic>>;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error fetching students: $e')),
        );
      }
    }
  }

  Future<void> _assignTask() async {
    try {
      if (_assignmentType == 'single' && _selectedStudents.length != 1) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Select one student for single assignment')),
          );
        }
        return;
      }
      if (_assignmentType == 'multiple' && _selectedStudents.isEmpty) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Select at least one student for multiple assignment')),
          );
        }
        return;
      }
      final studentIds = _assignmentType == 'all' ? _students.map((s) => s['id'] as String).toList() : _selectedStudents;
      for (var studentId in studentIds) {
        await supabase.from('tasks').insert({
          'student_id': studentId,
          'title': _titleController.text,
          'description': _descriptionController.text,
          'status': 'pending',
        });
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Task assigned successfully')),
        );
        _titleController.clear();
        _descriptionController.clear();
        setState(() {
          _selectedStudents = [];
        });
      }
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'Assignment Type',
                  prefixIcon: const Icon(Icons.category),
                  filled: true,
                  fillColor: const Color(0xFF374151),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                value: _assignmentType,
                onChanged: (value) {
                  setState(() {
                    _assignmentType = value;
                    if (value == 'all') _selectedStudents = _students.map((s) => s['id'] as String).toList();
                    else _selectedStudents = [];
                  });
                },
                items: ['single', 'multiple', 'all']
                    .map<DropdownMenuItem<String>>((type) => DropdownMenuItem<String>(
                  value: type,
                  child: Text(type),
                ))
                    .toList(),
              ).animate().slideX(duration: 500.ms, begin: -0.2),
              const SizedBox(height: 12),
              if (_assignmentType != 'all') ...[
                _assignmentType == 'single'
                    ? DropdownButtonFormField<String>(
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
                  value: _selectedStudents.isNotEmpty ? _selectedStudents.first : null,
                  onChanged: (value) => setState(() => _selectedStudents = [value!]),
                  items: _students
                      .map<DropdownMenuItem<String>>((student) => DropdownMenuItem<String>(
                    value: student['id'] as String,
                    child: Text(student['name']),
                  ))
                      .toList(),
                  isExpanded: true,
                ).animate().slideX(duration: 500.ms, begin: -0.2, delay: 100.ms)
                    : Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Color(0xFF374151),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Select Students',
                        style: TextStyle(color: Colors.white60, fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _students.map((student) {
                          final studentId = student['id'] as String;
                          final isSelected = _selectedStudents.contains(studentId);
                          return ChoiceChip(
                            label: Text(student['name']),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                if (selected) {
                                  _selectedStudents.add(studentId);
                                } else {
                                  _selectedStudents.remove(studentId);
                                }
                              });
                            },
                            selectedColor: Color(0xFF00C4CC),
                            backgroundColor: Color(0xFF2A2A52),
                            labelStyle: TextStyle(color: Colors.white),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ).animate().slideX(duration: 500.ms, begin: -0.2, delay: 100.ms),
              ],
              const SizedBox(height: 12),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Task Title',
                  prefixIcon: Icon(Icons.title),
                ),
              ).animate().slideX(duration: 500.ms, begin: -0.2, delay: 200.ms),
              const SizedBox(height: 12),
              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  prefixIcon: Icon(Icons.description),
                ),
              ).animate().slideX(duration: 500.ms, begin: -0.2, delay: 300.ms),
              const SizedBox(height: 20),
              _buildButton('Assign Task', _assignTask),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton(String label, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4C1D95), Color(0xFF00C4CC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          minimumSize: const Size(double.infinity, 50),
        ),
        child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    ).animate().scale(duration: 500.ms);
  }
}