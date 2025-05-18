import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  _ReportsScreenState createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> _topPerformers = [];

  @override
  void initState() {
    super.initState();
    _fetchTopPerformers();
  }

  Future<void> _fetchTopPerformers() async {
    final response = await supabase
        .from('top_performers')
        .select();

    setState(() {
      _topPerformers = List<Map<String, dynamic>>.from(response);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top Performers')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          height: 300,
          child: BarChart(
            BarChartData(
              barGroups: _topPerformers
                  .asMap()
                  .entries
                  .map((entry) => BarChartGroupData(
                x: entry.key,
                barRods: [
                  BarChartRodData(
                    toY: entry.value['count'].toDouble(),
                    color: Colors.blue,
                  ),
                ],
              ))
                  .toList(),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) =>
                        Text(_topPerformers[value.toInt()]['name']),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}