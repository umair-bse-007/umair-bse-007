import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/excel_service.dart';

class ExcelUploadScreen extends StatelessWidget {
  final ExcelService _excelService = ExcelService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Upload Batch Data')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Upload Excel file with format:'),
            Text('Student Name, Email, Batch ID, Department ID, Advisor Email'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                try {
                  await _excelService.uploadExcel();
                  Get.snackbar('Success', 'Data uploaded', backgroundColor: Colors.green);
                } catch (e) {
                  Get.snackbar('Error', 'Failed to upload data', backgroundColor: Colors.red);
                }
              },
              child: Text('Upload Excel File'),
            ),
          ],
        ),
      ),
    );
  }
}