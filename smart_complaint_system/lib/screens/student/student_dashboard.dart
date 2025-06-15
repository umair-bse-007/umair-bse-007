import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'complaint_submission.dart';
import 'complaint_history.dart';

class StudentDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Student Dashboard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Get.to(() => ComplaintSubmissionScreen()),
              child: Text('Submit Complaint'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.to(() => ComplaintHistoryScreen()),
              child: Text('View Complaint History'),
            ),
          ],
        ),
      ),
    );
  }
}