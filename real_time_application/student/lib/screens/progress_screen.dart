import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  _ProgressScreenState createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final supabase = Supabase.instance.client;
  int _completedTasks = 0;
  int _pendingTasks = 0;

  @override
  void initState() {
    super.initState();
    _fetchProgress();
  }

  Future<void> _fetchProgress() async {
    final completed = await supabase
        .from('tasks')
        .select()
        .eq('student_id', supabase.auth.currentUser!.id)
        .eq('status', 'completed')
        .count();
    final pending = await supabase
        .from('tasks')
        .select()
        .eq('student_id', supabase.auth.currentUser!. id)
        .eq('status', 'pending')
        .count();
    setState(() {
      _completedTasks = completed.count;
      _pendingTasks = pending.count;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Progress')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      value: _completedTasks.toDouble(),
                      color: Colors.green,
                      title: 'Completed',
                    ),
                    PieChartSectionData(
                      value: _pendingTasks.toDouble(),
                      color: Colors.red,
                      title: 'Pending',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Completed: $_completedTasks'),
            Text('Pending: $_pendingTasks'),
          ],
        ),
      ),
    );
  }
}