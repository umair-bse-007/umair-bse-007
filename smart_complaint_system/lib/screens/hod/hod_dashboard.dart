import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/complaint.dart';
import '../../services/database_service.dart';
import '../../widgets/complaint_card.dart';

class HodDashboard extends StatefulWidget {
  @override
  _HodDashboardState createState() => _HodDashboardState();
}

class _HodDashboardState extends State<HodDashboard> {
  final DatabaseService _databaseService = DatabaseService();
  String _filterStatus = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('HOD Dashboard')),
      body: Column(
        children: [
          DropdownButton<String>(
            value: _filterStatus,
            items: ['All', 'Escalated to HOD', 'Resolved', 'Rejected']
                .map((status) => DropdownMenuItem(value: status, child: Text(status)))
                .toList(),
            onChanged: (value) => setState(() => _filterStatus = value!),
          ),
          Expanded(
            child: StreamBuilder<List<Complaint>>(
              stream: _databaseService.getComplaintsForUser('hod').asStream(),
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