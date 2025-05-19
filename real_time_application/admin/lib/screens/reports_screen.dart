import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({Key? key}) : super(key: key);

  @override
  _ReportsScreenState createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> _topPerformers = [];
  List<Map<String, dynamic>> _taskProgress = [];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final performers = await supabase.from('top_performers').select();
      final tasks = await supabase.from('tasks').select();
      if (mounted) {
        setState(() {
          _topPerformers = List<Map<String, dynamic>>.from(performers);
          _taskProgress = tasks.map((task) {
            return {
              'time': DateTime.now().subtract(Duration(days: tasks.indexOf(task))).toIso8601String().split('T').first,
              'progress': task['status'] == 'completed' ? 100.0 : 50.0,
            };
          }).toList();
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error fetching data: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top Performers & Progress')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Top Performers',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 200,
                child: _topPerformers.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : BarChart(
                  BarChartData(
                    barGroups: _topPerformers
                        .asMap()
                        .entries
                        .map((entry) => BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: (entry.value['count'] ?? 0).toDouble(),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1A0033), Color(0xFF00C4CC)],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ],
                    ))
                        .toList(),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) => Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              _topPerformers[value.toInt()]['name'] ?? 'Unknown',
                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                          ),
                          reservedSize: 30,
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 40,
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    gridData: FlGridData(show: true, drawVerticalLine: false),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Task Progress',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 200,
                child: _taskProgress.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : LineChart(
                  LineChartData(
                    lineBarsData: [
                      LineChartBarData(
                        spots: _taskProgress
                            .asMap()
                            .entries
                            .map((entry) => FlSpot(entry.key.toDouble(), entry.value['progress'] ?? 0))
                            .toList(),
                        isCurved: true,
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1A0033), Color(0xFF00C4CC)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        barWidth: 2,
                        dotData: const FlDotData(show: false),
                      ),
                    ],
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) => Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              _taskProgress[value.toInt()]['time']?.split('-').last ?? '',
                              style: const TextStyle(color: Colors.white70, fontSize: 10),
                            ),
                          ),
                          reservedSize: 22,
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 28,
                        ),
                      ),
                    ),
                    gridData: FlGridData(show: true),
                    borderData: FlBorderData(show: true),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}