import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdvisorDashboard extends StatefulWidget {
  @override
  _AdvisorDashboardState createState() => _AdvisorDashboardState();
}

class _AdvisorDashboardState extends State<AdvisorDashboard> {
  String _filter = 'All';
  List<Map<String, dynamic>> _complaints = [
    {'id': 1, 'title': 'Network Issue', 'status': 'In Progress', 'studentId': 'CS001'},
    {'id': 2, 'title': 'Lab Access', 'status': 'Resolved', 'studentId': 'CS002'},
    {'id': 3, 'title': 'Fee Query', 'status': 'Escalated to HOD', 'studentId': 'CS001'},
    {'id': 4, 'title': 'Printer Jam', 'status': 'Submitted', 'studentId': 'CS003'},
    {'id': 5, 'title': 'Software Bug', 'status': 'In Review', 'studentId': 'CS004'},
    {'id': 6, 'title': 'Room Booking', 'status': 'Rejected', 'studentId': 'CS005'},
    {'id': 7, 'title': 'Internet Slow', 'status': 'In Progress', 'studentId': 'CS006'},
  ];

  List<Map<String, dynamic>> getFilteredComplaints() {
    return _complaints.where((complaint) {
      if (_filter == 'All') return true;
      return complaint['status'] == _filter && complaint['studentId'].isNotEmpty;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6B73FF), Color(0xFF00D4FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                height: 100,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Color(0xFF1F2A44).withOpacity(0.9),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.dashboard_rounded, color: Colors.white, size: 28),
                        SizedBox(width: 10),
                        Text(
                          'Advisor Dashboard',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: Icon(Icons.logout_rounded, color: Colors.white, size: 28),
                      onPressed: () => Get.back(),
                      tooltip: 'Logout',
                      splashRadius: 20,
                    ),
                  ],
                ),
              ),
              // Main Content
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    color: Colors.white.withOpacity(0.95),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header and Filter
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Request Management',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1F2A44),
                                  fontFamily: 'Poppins',
                                  letterSpacing: 0.5,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Color(0xFF6B73FF), width: 1),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 4,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: DropdownButton<String>(
                                  value: _filter,
                                  items: [
                                    'All',
                                    'Escalated to HOD',
                                    'Submitted',
                                    'In Progress',
                                    'Solved',
                                    'Rejected'
                                  ].map((String value) => DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(
                                      value,
                                      style: TextStyle(
                                        color: Color(0xFF1F2A44),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ))
                                      .toList(),
                                  onChanged: (String? newValue) {
                                    if (newValue != null) {
                                      setState(() => _filter = newValue);
                                    }
                                  },
                                  dropdownColor: Colors.white,
                                  underline: SizedBox(),
                                  icon: Icon(Icons.filter_alt_rounded, color: Color(0xFF6B73FF), size: 20),
                                  elevation: 2,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          // Complaints List
                          Expanded(
                            child: Container(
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
                              child: ListView.builder(
                                physics: BouncingScrollPhysics(),
                                itemCount: getFilteredComplaints().length,
                                itemBuilder: (context, index) {
                                  final complaint = getFilteredComplaints()[index];
                                  return Padding(
                                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                                    child: AnimatedContainer(
                                      duration: Duration(milliseconds: 200),
                                      curve: Curves.easeInOut,
                                      child: Card(
                                        elevation: 3,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                        color: Colors.white,
                                        child: ListTile(
                                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                          leading: CircleAvatar(
                                            radius: 20,
                                            backgroundColor: Color(0xFF6B73FF),
                                            child: Text(
                                              complaint['id'].toString(),
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                fontFamily: 'Roboto',
                                              ),
                                            ),
                                          ),
                                          title: Text(
                                            complaint['title'],
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF1F2A44),
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          subtitle: Padding(
                                            padding: EdgeInsets.only(top: 6),
                                            child: Text(
                                              'Status: ${complaint['status']} | ID: ${complaint['studentId']}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[700],
                                                fontFamily: 'Roboto',
                                                height: 1.4,
                                              ),
                                            ),
                                          ),
                                          trailing: Container(
                                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: _getStatusColor(complaint['status']).withOpacity(0.15),
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.circle,
                                                  color: _getStatusColor(complaint['status']),
                                                  size: 12,
                                                ),
                                                SizedBox(width: 6),
                                                Text(
                                                  complaint['status'],
                                                  style: TextStyle(
                                                    color: _getStatusColor(complaint['status']),
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          onTap: () {
                                            Get.snackbar(
                                              complaint['title'],
                                              'Status: ${complaint['status']} | Student ID: ${complaint['studentId']}',
                                              snackPosition: SnackPosition.BOTTOM,
                                              backgroundColor: Colors.white.withOpacity(0.95),
                                              borderRadius: 12,
                                              margin: EdgeInsets.all(12),
                                              colorText: Color(0xFF1F2A44),
                                              duration: Duration(seconds: 2),
                                              animationDuration: Duration(milliseconds: 300),
                                              forwardAnimationCurve: Curves.easeOutBack,
                                              reverseAnimationCurve: Curves.easeInBack,
                                              icon: Icon(Icons.info_outline, color: Color(0xFF6B73FF)),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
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