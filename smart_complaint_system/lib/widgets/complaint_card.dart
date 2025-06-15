import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/complaint.dart';
import '../screens/advisor/complaint_details.dart' as advisor;
import '../screens/hod/complaint_details.dart' as hod;

class ComplaintCard extends StatelessWidget {
  final Complaint complaint;

  ComplaintCard({required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        title: Text(complaint.title),
        subtitle: Text('Status: ${complaint.status}'),
        onTap: () {
          final userId = Supabase.instance.client.auth.currentUser?.id;
          final isHod = userId == complaint.hodId;
          Get.to(() => isHod
              ? hod.ComplaintDetailsScreen(complaint: complaint)
              : advisor.ComplaintDetailsScreen(complaint: complaint));
        },
      ),
    );
  }
}