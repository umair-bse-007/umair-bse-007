import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/auth_service.dart';
import '../login_screen.dart';

class AdminDashboard extends StatefulWidget {
  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final AuthService _authService = AuthService();
  String _selectedMenu = 'Complaints';
  String _filter = 'All';
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _studentIdController = TextEditingController();
  final _batchNameController = TextEditingController();
  final _batchIdController = TextEditingController();
  final _deptNameController = TextEditingController();
  final _deptIdController = TextEditingController();
  List<Map<String, dynamic>> _complaints = [
    {'id': 1, 'title': 'Network Issue', 'status': 'In Progress', 'studentId': 'CS001'},
    {'id': 2, 'title': 'Lab Access', 'status': 'Resolved', 'studentId': 'CS002'},
    {'id': 3, 'title': 'Fee Query', 'status': 'Escalated to HOD', 'studentId': 'CS001'},
    {'id': 4, 'title': 'Printer Jam', 'status': 'Submitted', 'studentId': 'CS003'},
    {'id': 5, 'title': 'Software Bug', 'status': 'In Review', 'studentId': 'CS004'},
    {'id': 6, 'title': 'Room Booking', 'status': 'Rejected', 'studentId': 'CS005'},
    {'id': 7, 'title': 'Internet Slow', 'status': 'In Progress', 'studentId': 'CS006'},
  ];
  List<Map<String, dynamic>> _students = [];
  List<Map<String, dynamic>> _batches = [];
  List<Map<String, dynamic>> _departments = [];

  void _logout() async {
    await _authService.supabase.auth.signOut();
    Get.offAll(() => LoginScreen());
  }

  Future<void> _addStudent() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty ||
        _nameController.text.isEmpty || _studentIdController.text.isEmpty) {
      Get.snackbar('Error', 'All fields are required', backgroundColor: Colors.red);
      return;
    }
    try {
      await _authService.addStudent(
        email: _emailController.text,
        password: _passwordController.text,
        name: _nameController.text,
        studentId: _studentIdController.text,
      );
      setState(() {
        _students.add({
          'email': _emailController.text,
          'name': _nameController.text,
          'studentId': _studentIdController.text,
          'time': DateTime.now().toString(),
        });
      });
      Get.snackbar('Success', 'Student added', backgroundColor: Colors.green);
      _emailController.clear();
      _passwordController.clear();
      _nameController.clear();
      _studentIdController.clear();
    } catch (e) {
      Get.snackbar('Error', 'Failed to add student: $e', backgroundColor: Colors.red);
    }
  }

  Future<void> _addBatch() async {
    if (_batchNameController.text.isEmpty || _batchIdController.text.isEmpty) {
      Get.snackbar('Error', 'Batch name and ID are required', backgroundColor: Colors.red);
      return;
    }
    try {
      setState(() {
        _batches.add({
          'batchId': _batchIdController.text,
          'name': _batchNameController.text,
          'time': DateTime.now().toString(),
        });
      });
      Get.snackbar('Success', 'Batch ${_batchNameController.text} added', backgroundColor: Colors.green);
      _batchNameController.clear();
      _batchIdController.clear();
    } catch (e) {
      Get.snackbar('Error', 'Failed to add batch: $e', backgroundColor: Colors.red);
    }
  }

  Future<void> _addDepartment() async {
    if (_deptNameController.text.isEmpty || _deptIdController.text.isEmpty) {
      Get.snackbar('Error', 'Department name and ID are required', backgroundColor: Colors.red);
      return;
    }
    try {
      setState(() {
        _departments.add({
          'deptId': _deptIdController.text,
          'name': _deptNameController.text,
          'time': DateTime.now().toString(),
        });
      });
      Get.snackbar('Success', 'Department ${_deptNameController.text} added', backgroundColor: Colors.green);
      _deptNameController.clear();
      _deptIdController.clear();
    } catch (e) {
      Get.snackbar('Error', 'Failed to add department: $e', backgroundColor: Colors.red);
    }
  }

  void _editStudent(int index) {
    final student = _students[index];
    _emailController.text = student['email'];
    _passwordController.text = ''; // Reset password for security
    _nameController.text = student['name'];
    _studentIdController.text = student['studentId'];
    Get.defaultDialog(
      title: 'Edit Student',
      content: Column(
        children: [
          _buildTextField(_emailController, 'Email'),
          _buildTextField(_passwordController, 'Password', obscure: true),
          _buildTextField(_nameController, 'Name'),
          _buildTextField(_studentIdController, 'Student ID'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            setState(() {
              _students[index] = {
                'email': _emailController.text,
                'name': _nameController.text,
                'studentId': _studentIdController.text,
                'time': DateTime.now().toString(),
              };
            });
            Get.back();
            _emailController.clear();
            _passwordController.clear();
            _nameController.clear();
            _studentIdController.clear();
            Get.snackbar('Success', 'Student updated', backgroundColor: Colors.green);
          },
          child: Text('Save'),
        ),
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel'),
        ),
      ],
    );
  }

  void _deleteStudent(int index) {
    setState(() {
      _students.removeAt(index);
    });
    Get.snackbar('Success', 'Student deleted', backgroundColor: Colors.green);
  }

  void _editBatch(int index) {
    final batch = _batches[index];
    _batchIdController.text = batch['batchId'];
    _batchNameController.text = batch['name'];
    Get.defaultDialog(
      title: 'Edit Batch',
      content: Column(
        children: [
          _buildTextField(_batchIdController, 'Batch ID'),
          _buildTextField(_batchNameController, 'Batch Name'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            setState(() {
              _batches[index] = {
                'batchId': _batchIdController.text,
                'name': _batchNameController.text,
                'time': DateTime.now().toString(),
              };
            });
            Get.back();
            _batchIdController.clear();
            _batchNameController.clear();
            Get.snackbar('Success', 'Batch updated', backgroundColor: Colors.green);
          },
          child: Text('Save'),
        ),
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel'),
        ),
      ],
    );
  }

  void _deleteBatch(int index) {
    setState(() {
      _batches.removeAt(index);
    });
    Get.snackbar('Success', 'Batch deleted', backgroundColor: Colors.green);
  }

  void _editDepartment(int index) {
    final dept = _departments[index];
    _deptIdController.text = dept['deptId'];
    _deptNameController.text = dept['name'];
    Get.defaultDialog(
      title: 'Edit Department',
      content: Column(
        children: [
          _buildTextField(_deptIdController, 'Department ID'),
          _buildTextField(_deptNameController, 'Department Name'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            setState(() {
              _departments[index] = {
                'deptId': _deptIdController.text,
                'name': _deptNameController.text,
                'time': DateTime.now().toString(),
              };
            });
            Get.back();
            _deptIdController.clear();
            _deptNameController.clear();
            Get.snackbar('Success', 'Department updated', backgroundColor: Colors.green);
          },
          child: Text('Save'),
        ),
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel'),
        ),
      ],
    );
  }

  void _deleteDepartment(int index) {
    setState(() {
      _departments.removeAt(index);
    });
    Get.snackbar('Success', 'Department deleted', backgroundColor: Colors.green);
  }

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
            colors: [Color(0xFF26A69A), Color(0xFFFF7043)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 250,
              color: Color(0xFF004D40),
              child: Column(
                children: [
                  SizedBox(height: 40),
                  ListTile(
                    leading: Icon(Icons.warning, color: Colors.white70, size: 24),
                    title: Text('Complaints', style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500)),
                    selected: _selectedMenu == 'Complaints',
                    onTap: () => setState(() => _selectedMenu = 'Complaints'),
                  ),
                  ListTile(
                    leading: Icon(Icons.people, color: Colors.white70, size: 24),
                    title: Text('Students', style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500)),
                    selected: _selectedMenu == 'Students',
                    onTap: () => setState(() => _selectedMenu = 'Students'),
                  ),
                  ListTile(
                    leading: Icon(Icons.group, color: Colors.white70, size: 24),
                    title: Text('Batches', style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500)),
                    selected: _selectedMenu == 'Batches',
                    onTap: () => setState(() => _selectedMenu = 'Batches'),
                  ),
                  ListTile(
                    leading: Icon(Icons.domain, color: Colors.white70, size: 24),
                    title: Text('Departments', style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500)),
                    selected: _selectedMenu == 'Departments',
                    onTap: () => setState(() => _selectedMenu = 'Departments'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Container(
                    height: 80,
                    color: Color(0xFF004D40),
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Admin Dashboard',
                          style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
                        ),
                        IconButton(
                          icon: Icon(Icons.logout, color: Colors.white, size: 24),
                          onPressed: _logout,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Expanded(
                            child: Card(
                              elevation: 8,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              color: Colors.white,
                              child: Padding(
                                padding: EdgeInsets.all(20),
                                child: _selectedMenu == 'Complaints'
                                    ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Complaint Management',
                                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF26A69A), fontFamily: 'Roboto'),
                                        ),
                                        DropdownButton<String>(
                                          value: _filter,
                                          items: ['All', 'Escalated to HOD', 'Submitted', 'In Progress', 'Solved', 'Rejected']
                                              .map((String value) => DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value, style: TextStyle(color: Color(0xFF26A69A), fontSize: 16)),
                                          ))
                                              .toList(),
                                          onChanged: (String? newValue) {
                                            if (newValue != null) setState(() => _filter = newValue);
                                          },
                                          dropdownColor: Colors.white,
                                          underline: Container(
                                            height: 2,
                                            color: Color(0xFF26A69A),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 20),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount: getFilteredComplaints().length,
                                        itemBuilder: (context, index) {
                                          final complaint = getFilteredComplaints()[index];
                                          return Card(
                                            elevation: 4,
                                            margin: EdgeInsets.symmetric(vertical: 8),
                                            color: Colors.white,
                                            child: ListTile(
                                              title: Text(complaint['title'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87)),
                                              subtitle: Text('Status: ${complaint['status']}', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                                              trailing: Text('ID: ${complaint['studentId']}', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                )
                                    : _selectedMenu == 'Students'
                                    ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Add New Student',
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF26A69A), fontFamily: 'Roboto'),
                                    ),
                                    SizedBox(height: 20),
                                    _buildTextField(_emailController, 'Email'),
                                    SizedBox(height: 12),
                                    _buildTextField(_passwordController, 'Password', obscure: true),
                                    SizedBox(height: 12),
                                    _buildTextField(_nameController, 'Name'),
                                    SizedBox(height: 12),
                                    _buildTextField(_studentIdController, 'Student ID'),
                                    SizedBox(height: 20),
                                    ElevatedButton(
                                      onPressed: _addStudent,
                                      child: Text('Add Student', style: TextStyle(fontSize: 16, color: Colors.white)),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF26A69A),
                                        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    Text('Student History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF26A69A))),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount: _students.length,
                                        itemBuilder: (context, index) {
                                          final student = _students[index];
                                          return Card(
                                            elevation: 2,
                                            margin: EdgeInsets.symmetric(vertical: 4),
                                            color: Colors.white,
                                            child: ListTile(
                                              title: Text(student['name'], style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                                              subtitle: Text('ID: ${student['studentId']} - ${student['time']}', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                              trailing: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  IconButton(
                                                    icon: Icon(Icons.edit, color: Color(0xFF26A69A)),
                                                    onPressed: () => _editStudent(index),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(Icons.delete, color: Colors.red),
                                                    onPressed: () => _deleteStudent(index),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                )
                                    : _selectedMenu == 'Batches'
                                    ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Add New Batch',
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF26A69A), fontFamily: 'Roboto'),
                                    ),
                                    SizedBox(height: 20),
                                    _buildTextField(_batchIdController, 'Batch ID'),
                                    SizedBox(height: 12),
                                    _buildTextField(_batchNameController, 'Batch Name'),
                                    SizedBox(height: 20),
                                    ElevatedButton(
                                      onPressed: _addBatch,
                                      child: Text('Add Batch', style: TextStyle(fontSize: 16, color: Colors.white)),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF26A69A),
                                        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    Text('Batch History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF26A69A))),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount: _batches.length,
                                        itemBuilder: (context, index) {
                                          final batch = _batches[index];
                                          return Card(
                                            elevation: 2,
                                            margin: EdgeInsets.symmetric(vertical: 4),
                                            color: Colors.white,
                                            child: ListTile(
                                              title: Text(batch['name'], style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                                              subtitle: Text('ID: ${batch['batchId']} - ${batch['time']}', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                              trailing: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  IconButton(
                                                    icon: Icon(Icons.edit, color: Color(0xFF26A69A)),
                                                    onPressed: () => _editBatch(index),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(Icons.delete, color: Colors.red),
                                                    onPressed: () => _deleteBatch(index),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                )
                                    : _selectedMenu == 'Departments'
                                    ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Add New Department',
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF26A69A), fontFamily: 'Roboto'),
                                    ),
                                    SizedBox(height: 20),
                                    _buildTextField(_deptIdController, 'Department ID'),
                                    SizedBox(height: 12),
                                    _buildTextField(_deptNameController, 'Department Name'),
                                    SizedBox(height: 20),
                                    ElevatedButton(
                                      onPressed: _addDepartment,
                                      child: Text('Add Department', style: TextStyle(fontSize: 16, color: Colors.white)),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF26A69A),
                                        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    Text('Department History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF26A69A))),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount: _departments.length,
                                        itemBuilder: (context, index) {
                                          final dept = _departments[index];
                                          return Card(
                                            elevation: 2,
                                            margin: EdgeInsets.symmetric(vertical: 4),
                                            color: Colors.white,
                                            child: ListTile(
                                              title: Text(dept['name'], style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                                              subtitle: Text('ID: ${dept['deptId']} - ${dept['time']}', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                              trailing: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  IconButton(
                                                    icon: Icon(Icons.edit, color: Color(0xFF26A69A)),
                                                    onPressed: () => _editDepartment(index),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(Icons.delete, color: Colors.red),
                                                    onPressed: () => _deleteDepartment(index),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                )
                                    : Center(child: Text('Coming Soon: $_selectedMenu', style: TextStyle(fontSize: 16, color: Colors.grey[600]))),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, {bool obscure = false}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Color(0xFF26A69A), fontSize: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Color(0xFF26A69A))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Color(0xFF26A69A), width: 2)),
        filled: true,
        fillColor: Colors.white.withOpacity(0.9),
      ),
    );
  }
}