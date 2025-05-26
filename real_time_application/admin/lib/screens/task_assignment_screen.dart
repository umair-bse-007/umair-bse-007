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
  final _feedbackController = TextEditingController();
  String? _assignmentType = 'single';
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> _students = [];
  List<Map<String, dynamic>> _tasks = [];
  List<String> _selectedStudents = [];

  @override
  void initState() {
    super.initState();
    _fetchStudents();
    _fetchTasks();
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

  Future<void> _fetchTasks() async {
    try {
      final response = await supabase.from('tasks').select('*, users(name)');
      if (mounted) {
        setState(() {
          _tasks = response as List<Map<String, dynamic>>;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error fetching tasks: $e')),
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
        _fetchTasks();
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  Future<void> _addFeedback(String taskId) async {
    try {
      await supabase.from('tasks').update({
        'feedback': _feedbackController.text,
      }).eq('id', taskId);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Feedback added successfully')),
        );
        _feedbackController.clear();
        _fetchTasks();
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  void _showFeedbackDialog(String taskId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Feedback'),
        content: TextField(
          controller: _feedbackController,
          decoration: const InputDecoration(labelText: 'Feedback'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              _addFeedback(taskId);
              Navigator.pop(context);
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalTasks = _tasks.length;
    final completedTasks = _tasks.where((task) => task['status'] == 'completed').length;
    final pendingTasks = _tasks.where((task) => task['status'] == 'pending').length;

    return Scaffold(
      appBar: AppBar(title: const Text('Assign & View Tasks')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F0526), Color(0xFFFF007F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Card(
                  color: Colors.white.withOpacity(0.05),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Text(
                          'Task Stats',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatCard('Total Tasks', totalTasks.toString()),
                            _buildStatCard('Completed', completedTasks.toString()),
                            _buildStatCard('Pending', pendingTasks.toString()),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Card(
                  color: Colors.white.withOpacity(0.05),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Text(
                          'Assign New Task',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: 'Assignment Type',
                            prefixIcon: const Icon(Icons.category, color: Colors.white70),
                            filled: true,
                            fillColor: Colors.white10,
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
                              prefixIcon: const Icon(Icons.person, color: Colors.white70),
                              filled: true,
                              fillColor: Colors.white10,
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
                              color: Colors.white10,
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
                                      selectedColor: Color(0xFFFF007F),
                                      backgroundColor: Color(0xFF0F0526),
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
                            prefixIcon: Icon(Icons.title, color: Colors.white70),
                            filled: true,
                            fillColor: Colors.white10,
                          ),
                        ).animate().slideX(duration: 500.ms, begin: -0.2, delay: 200.ms),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _descriptionController,
                          decoration: const InputDecoration(
                            labelText: 'Description',
                            prefixIcon: Icon(Icons.description, color: Colors.white70),
                            filled: true,
                            fillColor: Colors.white10,
                          ),
                        ).animate().slideX(duration: 500.ms, begin: -0.2, delay: 300.ms),
                        const SizedBox(height: 20),
                        _buildButton('Assign Task', _assignTask),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Assigned Tasks',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                _tasks.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _tasks.length,
                  itemBuilder: (context, index) {
                    final task = _tasks[index];
                    return Card(
                      color: Colors.white.withOpacity(0.05),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        title: Text(
                          task['title'],
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Student: ${task['users']['name']}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            Text(
                              'Status: ${task['status']}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            if (task['feedback'] != null)
                              Text(
                                'Feedback: ${task['feedback']}',
                                style: const TextStyle(color: Colors.white70),
                              ),
                          ],
                        ),
                        trailing: task['status'] == 'completed'
                            ? IconButton(
                          icon: const Icon(Icons.feedback, color: Colors.white70),
                          onPressed: () => _showFeedbackDialog(task['id']),
                        )
                            : null,
                      ),
                    ).animate().fadeIn(duration: 500.ms, delay: (index * 100).ms);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildButton(String label, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F0526), Color(0xFFFF007F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.pinkAccent.withOpacity(0.3), blurRadius: 10)],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          minimumSize: const Size(double.infinity, 50),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    ).animate().scale(duration: 500.ms);
  }
}