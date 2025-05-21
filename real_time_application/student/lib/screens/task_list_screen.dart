import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../services/supabase_service.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  _TaskListScreenState createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final SupabaseService _supabaseService = SupabaseService();
  List<Task> _tasks = [];

  @override
  void initState() {
    super.initState();
    _fetchTasks();
    _supabaseService
        .streamTasks(_supabaseService.supabase.auth.currentUser!.id)
        .listen((tasks) {
      setState(() {
        _tasks = tasks;
      });
    });
  }

  Future<void> _fetchTasks() async {
    final tasks = await _supabaseService.getTasks(
        _supabaseService.supabase.auth.currentUser!.id);
    setState(() {
      _tasks = tasks;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        backgroundColor: Colors.blueAccent,
      ),
      body: _tasks.isEmpty
          ? const Center(child: Text('No tasks available'))
          : ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          return FadeInUp(
            delay: Duration(milliseconds: index * 100),
            child: TaskCard(
              task: _tasks[index],
              onComplete: () async {
                await _supabaseService.markTaskComplete(_tasks[index].id);
              },
            ),
          );
        },
      ),
    );
  }
}