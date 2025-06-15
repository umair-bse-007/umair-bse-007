import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/complaint.dart';
import '../../services/database_service.dart';
import '../../widgets/timeline_widget.dart';

class ComplaintHistoryScreen extends StatelessWidget {
  final DatabaseService _databaseService = DatabaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Complaint History')),
      body: StreamBuilder<List<Complaint>>(
        stream: _databaseService.getComplaintsForUser('student').asStream(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final complaints = snapshot.data!;
          return ListView.builder(
            itemCount: complaints.length,
            itemBuilder: (context, index) {
              final complaint = complaints[index];
              return ListTile(
                title: Text(complaint.title),
                subtitle: Text('Status: ${complaint.status}'),
                onTap: () => Get.to(() => TimelineWidget(complaint: complaint)),
              );
            },
          );
        },
      ),
    );
  }
}