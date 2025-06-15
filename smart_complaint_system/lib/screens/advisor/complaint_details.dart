import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/complaint.dart';
import '../../services/database_service.dart';
import '../../widgets/timeline_widget.dart';

class ComplaintDetailsScreen extends StatefulWidget {
  final Complaint complaint;

  ComplaintDetailsScreen({required this.complaint});

  @override
  _ComplaintDetailsScreenState createState() => _ComplaintDetailsScreenState();
}

class _ComplaintDetailsScreenState extends State<ComplaintDetailsScreen> {
  final _commentController = TextEditingController();
  final DatabaseService _databaseService = DatabaseService();

  Future<void> _resolveComplaint() async {
    await _databaseService.updateComplaintStatus(
      widget.complaint.id,
      'Resolved',
      comment: _commentController.text,
    );
    Get.back();
  }

  Future<void> _escalateComplaint() async {
    final hod = await Supabase.instance.client
        .from('batches')
        .select('department { hod_id }')
        .eq('id', widget.complaint.batchId)
        .single();
    await _databaseService.escalateComplaint(
      widget.complaint.id,
      hod['department']['hod_id'],
      _commentController.text,
    );
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.complaint.title)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Description: ${widget.complaint.description}'),
            if (widget.complaint.mediaUrl != null)
              TextButton(
                onPressed: () async {
                  if (await canLaunchUrl(Uri.parse(widget.complaint.mediaUrl!))) {
                    await launchUrl(Uri.parse(widget.complaint.mediaUrl!));
                  }
                },
                child: Text('View Media'),
              ),
            Text('Status: ${widget.complaint.status}'),
            TextFormField(
              controller: _commentController,
              decoration: InputDecoration(labelText: 'Add Comment'),
              maxLines: 3,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _resolveComplaint,
                  child: Text('Resolve'),
                ),
                ElevatedButton(
                  onPressed: _escalateComplaint,
                  child: Text('Escalate to HOD'),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(child: TimelineWidget(complaint: widget.complaint)),
          ],
        ),
      ),
    );
  }
}