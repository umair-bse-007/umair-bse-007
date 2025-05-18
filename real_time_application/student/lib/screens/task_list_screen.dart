import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  _TaskListScreenState createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> _tasks = [];

  @override
  void initState() {
    super.initState();
    _fetchTasks();
    // Real-time subscription
    supabase
        .from('tasks')
        .stream(primaryKey: ['id'])
        .eq('student_id', supabase.auth.currentUser!.id)
        .listen((List<Map<String, dynamic>> tasks) {
      setState(() {
        _tasks = tasks;
      });
    });
  }

  Future<void> _fetchTasks() async {
    final response = await supabase
        .from('tasks')
        .select()
        .eq('student_id', supabase.auth.currentUser!.id);
    setState(() {
      _tasks = response as List<Map<String, dynamic>>;
    });
  }

  Future<void> _markTaskComplete(String taskId) async {
    try {
      await supabase
          .from('tasks')
          .update({'status': 'completed', 'completed_at': DateTime.now().toIso8601String()})
          .eq('id', taskId);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task marked as complete')),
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
      appBar: AppBar(title: const Text('My Tasks')),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return ListTile(
            title: Text(task['title']),
            subtitle: Text(task['description'] ?? ''),
            trailing: task['status'] == 'pending'
                ? ElevatedButton(
              onPressed: () => _markTaskComplete(task['id']),
              child: const Text('Complete'),
            )
                : const Text('Completed'),
          );
        },
      ),
    );
  }
}