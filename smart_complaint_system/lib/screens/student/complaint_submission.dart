import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../services/database_service.dart';

class ComplaintSubmissionScreen extends StatefulWidget {
  @override
  _ComplaintSubmissionScreenState createState() =>
      _ComplaintSubmissionScreenState();
}

class _ComplaintSubmissionScreenState extends State<ComplaintSubmissionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _mediaUrlController = TextEditingController();
  final DatabaseService _databaseService = DatabaseService();

  Future<void> _submitComplaint() async {
    if (_formKey.currentState!.validate()) {
      try {
        await _databaseService.submitComplaint(
          title: _titleController.text,
          description: _descriptionController.text,
          mediaUrl: _mediaUrlController.text.isEmpty ? null : _mediaUrlController.text,
        );
        Get.snackbar('Success', 'Complaint submitted', backgroundColor: Colors.green);
        Get.back();
      } catch (e) {
        Get.snackbar('Error', 'Failed to submit complaint', backgroundColor: Colors.red);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Submit Complaint')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: 'Title'),
                validator: (value) =>
                value!.isEmpty ? 'Please enter a title' : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(labelText: 'Description'),
                maxLines: 4,
                validator: (value) =>
                value!.isEmpty ? 'Please enter a description' : null,
              ),
              TextFormField(
                controller: _mediaUrlController,
                decoration: InputDecoration(
                    labelText: 'Google Drive Link (Optional)'),
                onTap: () async {
                  const url = 'https://drive.google.com';
                  if (await canLaunchUrl(Uri.parse(url))) {
                    await launchUrl(Uri.parse(url));
                  }
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitComplaint,
                child: Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}