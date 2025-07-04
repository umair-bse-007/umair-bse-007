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
      appBar: AppBar(
        title: Text(
          widget.complaint.title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: Color(0xFF1F2A44),
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6B73FF), Color(0xFF00D4FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 1.0],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            color: Colors.white.withOpacity(0.95),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Description
                  Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2A44),
                      fontFamily: 'Poppins',
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.complaint.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[800],
                      fontFamily: 'Roboto',
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 16),
                  // Media URL
                  if (widget.complaint.mediaUrl != null)
                    TextButton(
                      onPressed: () async {
                        if (await canLaunchUrl(Uri.parse(widget.complaint.mediaUrl!))) {
                          await launchUrl(Uri.parse(widget.complaint.mediaUrl!));
                        } else {
                          Get.snackbar(
                            'Error',
                            'Cannot open media URL',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.red[600],
                            colorText: Colors.white,
                            margin: EdgeInsets.all(12),
                            borderRadius: 12,
                          );
                        }
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        backgroundColor: Color(0xFF6B73FF).withOpacity(0.1),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.link, color: Color(0xFF6B73FF), size: 20),
                          SizedBox(width: 8),
                          Text(
                            'View Media',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF6B73FF),
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Roboto',
                            ),
                          ),
                        ],
                      ),
                    ),
                  SizedBox(height: 16),
                  // Status
                  Text(
                    'Status',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2A44),
                      fontFamily: 'Poppins',
                    ),
                  ),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getStatusColor(widget.complaint.status).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.circle,
                          color: _getStatusColor(widget.complaint.status),
                          size: 12,
                        ),
                        SizedBox(width: 8),
                        Text(
                          widget.complaint.status,
                          style: TextStyle(
                            fontSize: 14,
                            color: _getStatusColor(widget.complaint.status),
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  // Comment Input
                  TextFormField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      labelText: 'Add Comment',
                      labelStyle: TextStyle(
                        color: Color(0xFF6B73FF),
                        fontFamily: 'Roboto',
                        fontSize: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Color(0xFF6B73FF)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Color(0xFF6B73FF).withOpacity(0.5)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Color(0xFF6B73FF), width: 2),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.all(12),
                    ),
                    maxLines: 3,
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1F2A44),
                      fontFamily: 'Roboto',
                    ),
                  ),
                  SizedBox(height: 20),
                  // Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: _resolveComplaint,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF00C4B4),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 3,
                          shadowColor: Colors.black.withOpacity(0.2),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.check_circle, size: 18),
                            SizedBox(width: 8),
                            Text(
                              'Resolve',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _escalateComplaint,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF6B73FF),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 3,
                          shadowColor: Colors.black.withOpacity(0.2),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.arrow_upward, size: 18),
                            SizedBox(width: 8),
                            Text(
                              'Escalate to HOD',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  // Timeline
                  Expanded(
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TimelineWidget(complaint: widget.complaint),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'In Progress':
        return Colors.orange[600]!;
      case 'Resolved':
      case 'Solved':
        return Colors.green[600]!;
      case 'Rejected':
        return Colors.red[600]!;
      case 'Escalated to HOD':
        return Colors.blue[600]!;
      case 'Submitted':
        return Colors.teal[600]!;
      case 'In Review':
        return Colors.purple[600]!;
      default:
        return Colors.grey[600]!;
    }
  }
}