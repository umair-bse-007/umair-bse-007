import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:animate_do/animate_do.dart';
import '../services/supabase_service.dart';
import '../models/task.dart';
import '../widgets/streak_widget.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  _ProgressScreenState createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final SupabaseService _supabaseService = SupabaseService();
  int _completedTasks = 0;
  int _pendingTasks = 0;
  int _streak = 0;

  @override
  void initState() {
    super.initState();
    _fetchProgress();
  }

  Future<void> _fetchProgress() async {
    final tasks = await _supabaseService.getTasks(
        _supabaseService.supabase.auth.currentUser!.id);
    final completed = tasks.where((task) => task.status == 'completed').length;
    final pending = tasks.where((task) => task.status == 'pending').length;

    int streak = 0;
    final completedTasks = tasks
        .where((task) => task.status == 'completed' && task.completedAt != null)
        .toList()
      ..sort((a, b) => b.completedAt!.compareTo(a.completedAt!));
    DateTime? lastDate;
    for (var task in completedTasks) {
      final completedDate = task.completedAt!.toLocal();
      final day = DateTime(completedDate.year, completedDate.month, completedDate.day);
      if (lastDate == null ||
          day.difference(lastDate).inDays == 1 ||
          day.difference(lastDate).inDays == 0) {
        streak++;
      } else {
        break;
      }
      lastDate = day;
    }

    setState(() {
      _completedTasks = completed;
      _pendingTasks = pending;
      _streak = streak;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Progress'),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInDown(
                child: const Text(
                  'Task Completion',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
              FadeInLeft(
                child: SizedBox(
                  height: 200,
                  child: PieChart(
                    PieChartData(
                      sections: [
                        PieChartSectionData(
                          value: _completedTasks.toDouble(),
                          color: Colors.green,
                          title: 'Completed',
                          radius: 80,
                          titleStyle: const TextStyle(color: Colors.white),
                        ),
                        PieChartSectionData(
                          value: _pendingTasks.toDouble(),
                          color: Colors.red,
                          title: 'Pending',
                          radius: 80,
                          titleStyle: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FadeInRight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('Completed: $_completedTasks'),
                    Text('Pending: $_pendingTasks'),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              FadeInUp(
                child: const Text(
                  'Streaks',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
              StreakWidget(streak: _streak),
            ],
          ),
        ),
      ),
    );
  }
}