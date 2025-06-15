import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/complaint.dart';
import '../../services/database_service.dart';
import '../../widgets/complaint_card.dart';

class AdvisorDashboard extends StatefulWidget {
  @override
  _AdvisorDashboardState createState() => _AdvisorDashboardState();
}

class _AdvisorDashboardState extends State<AdvisorDashboard> {
  final DatabaseService _databaseService = DatabaseService();
  String _filterStatus = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Advisor Dashboard')),
      body: Column(
        children: [
          DropdownButton<String>(
            value: _filterStatus,
            items: ['All', 'Submitted', 'In Progress', 'Escalated to HOD', 'Resolved', 'Rejected']
                .map((status) => DropdownMenuItem(value: status, child: Text(status)))
                .toList(),
            onChanged: (value) => setState(() => _filterStatus = value!),
          ),
          Expanded(
            child: StreamBuilder<List<Complaint>>(
              stream: _databaseService.getComplaintsForUser('advisor').asStream(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
                final complaints = snapshot.data!
                    .where((c) => _filterStatus == 'All' || c.status == _filterStatus)
                    .toList();
                return ListView.builder(
                  itemCount: complaints.length,
                  itemBuilder: (context, index) {
                    return ComplaintCard(complaint: complaints[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}