import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'department_management.dart';
import 'excel_upload.dart';

class AdminDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin Dashboard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Get.to(() => DepartmentManagementScreen()),
              child: Text('Manage Departments'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.to(() => ExcelUploadScreen()),
              child: Text('Upload Batch Data'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Placeholder for complaint stats
                Get.snackbar('Info', 'Stats dashboard not implemented yet');
              },
              child: Text('View Complaint Stats'),
            ),
          ],
        ),
      ),
    );
  }
}