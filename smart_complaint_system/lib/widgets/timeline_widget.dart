import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/complaint.dart';
import '../services/database_service.dart';

class TimelineWidget extends StatelessWidget {
  final Complaint complaint;

  TimelineWidget({required this.complaint});

  @override
  Widget build(BuildContext context) {
    final DatabaseService _databaseService = DatabaseService();

    return StreamBuilder(
      stream: _databaseService.getComments(complaint.id).asStream(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
        final comments = snapshot.data!;
        return ListView(
          children: [
            ListTile(
              title: Text('Submitted'),
              subtitle: Text(DateFormat('yyyy-MM-dd HH:mm').format(complaint.createdAt)),
            ),
            ...comments.map((comment) => ListTile(
              title: Text('Comment'),
              subtitle: Text('${comment.comment}\n${DateFormat('yyyy-MM-dd HH:mm').format(comment.createdAt)}'),
            )),
            if (complaint.hodId != null)
              ListTile(
                title: Text('Escalated to HOD'),
                subtitle: Text(DateFormat('yyyy-MM-dd HH:mm').format(complaint.updatedAt)),
              ),
            ListTile(
              title: Text('Current Status: ${complaint.status}'),
              subtitle: Text(DateFormat('yyyy-MM-dd HH:mm').format(complaint.updatedAt)),
            ),
          ],
        );
      },
    );
  }
}