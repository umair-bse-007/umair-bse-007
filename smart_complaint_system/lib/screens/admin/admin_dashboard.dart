import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/auth_service.dart';
import '../login_screen.dart';

class AdminDashboard extends StatefulWidget {
  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> with SingleTickerProviderStateMixin {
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

  // Initialize lists with sample data to ensure history is not empty
  List<Map<String, dynamic>> _complaints = [
    {'id': 1, 'title': 'Network Issue', 'status': 'In Progress', 'studentId': 'CS001'},
    {'id': 2, 'title': 'Lab Access', 'status': 'Resolved', 'studentId': 'CS002'},
    {'id': 3, 'title': 'Fee Query', 'status': 'Escalated to HOD', 'studentId': 'CS001'},
    {'id': 4, 'title': 'Printer Jam', 'status': 'Submitted', 'studentId': 'CS003'},
    {'id': 5, 'title': 'Software Bug', 'status': 'In Review', 'studentId': 'CS004'},
    {'id': 6, 'title': 'Room Booking', 'status': 'Rejected', 'studentId': 'CS005'},
    {'id': 7, 'title': 'Internet Slow', 'status': 'In Progress', 'studentId': 'CS006'},
  ];
  List<Map<String, dynamic>> _students = [
    {'email': 'test1@comsats.edu', 'name': 'Ali Khan', 'studentId': 'CS001', 'time': '2025-07-04 10:00:00'},
    {'email': 'test2@comsats.edu', 'name': 'Sara Ahmed', 'studentId': 'CS002', 'time': '2025-07-04 11:00:00'},
  ];
  List<Map<String, dynamic>> _batches = [
    {'batchId': 'B001', 'name': 'Batch 2023', 'time': '2025-07-04 12:00:00'},
    {'batchId': 'B002', 'name': 'Batch 2024', 'time': '2025-07-04 13:00:00'},
  ];
  List<Map<String, dynamic>> _departments = [
    {'deptId': 'D001', 'name': 'Computer Science', 'time': '2025-07-04 14:00:00'},
    {'deptId': 'D002', 'name': 'Electrical Engineering', 'time': '2025-07-04 15:00:00'},
  ];

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _studentIdController.dispose();
    _batchNameController.dispose();
    _batchIdController.dispose();
    _deptNameController.dispose();
    _deptIdController.dispose();
    super.dispose();
  }

  void _logout() async {
    await _authService.supabase.auth.signOut();
    Get.offAll(() => LoginScreen());
  }

  Future<void> _addStudent() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty ||
        _nameController.text.isEmpty || _studentIdController.text.isEmpty) {
      Get.snackbar('Error', 'All fields are required',
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16));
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
      Get.snackbar('Success', 'Student added successfully',
          backgroundColor: Colors.green[700],
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16));
      _emailController.clear();
      _passwordController.clear();
      _nameController.clear();
      _studentIdController.clear();
    } catch (e) {
      Get.snackbar('Error', 'Failed to add student: $e',
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16));
    }
  }

  Future<void> _addBatch() async {
    if (_batchNameController.text.isEmpty || _batchIdController.text.isEmpty) {
      Get.snackbar('Error', 'Batch name and ID are required',
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16));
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
      Get.snackbar('Success', 'Batch ${_batchNameController.text} added',
          backgroundColor: Colors.green[700],
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16));
      _batchNameController.clear();
      _batchIdController.clear();
    } catch (e) {
      Get.snackbar('Error', 'Failed to add batch: $e',
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16));
    }
  }

  Future<void> _addDepartment() async {
    if (_deptNameController.text.isEmpty || _deptIdController.text.isEmpty) {
      Get.snackbar('Error', 'Department name and ID are required',
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16));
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
      Get.snackbar('Success', 'Department ${_deptNameController.text} added',
          backgroundColor: Colors.green[700],
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16));
      _deptNameController.clear();
      _deptIdController.clear();
    } catch (e) {
      Get.snackbar('Error', 'Failed to add department: $e',
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16));
    }
  }

  void _editStudent(int index) {
    final student = _students[index];
    _emailController.text = student['email'];
    _passwordController.text = '';
    _nameController.text = student['name'];
    _studentIdController.text = student['studentId'];
    Get.defaultDialog(
      title: 'Edit Student',
      titleStyle: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.blue[900],
        fontFamily: 'Poppins',
      ),
      contentPadding: EdgeInsets.all(16),
      content: Column(
        children: [
          _buildTextField(_emailController, 'Email'),
          SizedBox(height: 12),
          _buildTextField(_passwordController, 'Password', obscure: true),
          SizedBox(height: 12),
          _buildTextField(_nameController, 'Name'),
          SizedBox(height: 12),
          _buildTextField(_studentIdController, 'Student ID'),
        ],
      ),
      actions: [
        ElevatedButton(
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
            Get.snackbar('Success', 'Student updated',
                backgroundColor: Colors.green[700],
                snackPosition: SnackPosition.TOP,
                colorText: Colors.white,
                borderRadius: 12,
                margin: EdgeInsets.all(16));
          },
          child: Text('Save', style: TextStyle(color: Colors.white, fontFamily: 'Poppins')),
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF1A237E),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            elevation: 2,
          ),
        ),
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel', style: TextStyle(color: Colors.grey[700], fontFamily: 'Poppins')),
        ),
      ],
      backgroundColor: Colors.white,
      radius: 16,
    );
  }

  void _deleteStudent(int index) {
    setState(() {
      _students.removeAt(index);
    });
    Get.snackbar('Success', 'Student deleted',
        backgroundColor: Colors.green[700],
        snackPosition: SnackPosition.TOP,
        colorText: Colors.white,
        borderRadius: 12,
        margin: EdgeInsets.all(16));
  }

  void _editBatch(int index) {
    final batch = _batches[index];
    _batchIdController.text = batch['batchId'];
    _batchNameController.text = batch['name'];
    Get.defaultDialog(
      title: 'Edit Batch',
      titleStyle: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.blue[900],
        fontFamily: 'Poppins',
      ),
      contentPadding: EdgeInsets.all(16),
      content: Column(
        children: [
          _buildTextField(_batchIdController, 'Batch ID'),
          SizedBox(height: 12),
          _buildTextField(_batchNameController, 'Batch Name'),
        ],
      ),
      actions: [
        ElevatedButton(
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
            Get.snackbar('Success', 'Batch updated',
                backgroundColor: Colors.green[700],
                snackPosition: SnackPosition.TOP,
                colorText: Colors.white,
                borderRadius: 12,
                margin: EdgeInsets.all(16));
          },
          child: Text('Save', style: TextStyle(color: Colors.white, fontFamily: 'Poppins')),
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF1A237E),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            elevation: 2,
          ),
        ),
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel', style: TextStyle(color: Colors.grey[700], fontFamily: 'Poppins')),
        ),
      ],
      backgroundColor: Colors.white,
      radius: 16,
    );
  }

  void _deleteBatch(int index) {
    setState(() {
      _batches.removeAt(index);
    });
    Get.snackbar('Success', 'Batch deleted',
        backgroundColor: Colors.green[700],
        snackPosition: SnackPosition.TOP,
        colorText: Colors.white,
        borderRadius: 12,
        margin: EdgeInsets.all(16));
  }

  void _editDepartment(int index) {
    final dept = _departments[index];
    _deptIdController.text = dept['deptId'];
    _deptNameController.text = dept['name'];
    Get.defaultDialog(
      title: 'Edit Department',
      titleStyle: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.blue[900],
        fontFamily: 'Poppins',
      ),
      contentPadding: EdgeInsets.all(16),
      content: Column(
        children: [
          _buildTextField(_deptIdController, 'Department ID'),
          SizedBox(height: 12),
          _buildTextField(_deptNameController, 'Department Name'),
        ],
      ),
      actions: [
        ElevatedButton(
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
            Get.snackbar('Success', 'Department updated',
                backgroundColor: Colors.green[700],
                snackPosition: SnackPosition.TOP,
                colorText: Colors.white,
                borderRadius: 12,
                margin: EdgeInsets.all(16));
          },
          child: Text('Save', style: TextStyle(color: Colors.white, fontFamily: 'Poppins')),
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF1A237E),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            elevation: 2,
          ),
        ),
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel', style: TextStyle(color: Colors.grey[700], fontFamily: 'Poppins')),
        ),
      ],
      backgroundColor: Colors.white,
      radius: 16,
    );
  }

  void _deleteDepartment(int index) {
    setState(() {
      _departments.removeAt(index);
    });
    Get.snackbar('Success', 'Department deleted',
        backgroundColor: Colors.green[700],
        snackPosition: SnackPosition.TOP,
        colorText: Colors.white,
        borderRadius: 12,
        margin: EdgeInsets.all(16));
  }

  List<Map<String, dynamic>> getFilteredComplaints() {
    return _complaints.where((complaint) {
      if (_filter == 'All') return true;
      return complaint['status'] == _filter && complaint['studentId'].isNotEmpty;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        primaryColor: Color(0xFF1A237E),
        colorScheme: ColorScheme.dark(
          primary: Color(0xFF1A237E),
          secondary: Color(0xFFFFCA28),
          surface: Color(0xFF121212),
          background: Color(0xFF0D0D0D),
        ),
        scaffoldBackgroundColor: Color(0xFF0D0D0D),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        textTheme: TextTheme(
          headlineSmall: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Poppins',
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white70,
            fontFamily: 'Poppins',
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.white60,
            fontFamily: 'Poppins',
          ),
        ),
        cardTheme: CardTheme(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          clipBehavior: Clip.antiAlias,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF1A237E),
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
            shadowColor: Colors.black26,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[800]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[800]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Color(0xFFFFCA28), width: 2),
          ),
          labelStyle: TextStyle(
            color: Colors.white70,
            fontFamily: 'Poppins',
          ),
          filled: true,
          fillColor: Color(0xFF1E1E1E),
          contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Admin Dashboard'),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(Icons.refresh, size: 28),
              onPressed: () => setState(() {}),
              tooltip: 'Refresh',
            ),
          ],
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1A237E), Color(0xFF3F51B5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFF121212),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xFF1E1E1E),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 6,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedMenu,
                            isExpanded: true,
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            items: ['Complaints', 'Students', 'Batches', 'Departments']
                                .map((menu) => DropdownMenuItem(
                              value: menu,
                              child: Text(
                                menu,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ))
                                .toList(),
                            onChanged: (value) => setState(() {
                              _selectedMenu = value!;
                              _animationController.reset();
                              _animationController.forward();
                            }),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              fontFamily: 'Poppins',
                            ),
                            icon: Icon(Icons.menu, color: Color(0xFFFFCA28)),
                            dropdownColor: Color(0xFF1E1E1E),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF1A237E), Color(0xFF3F51B5)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            spreadRadius: 1,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: Icon(Icons.logout, color: Colors.white, size: 24),
                        onPressed: _logout,
                        tooltip: 'Logout',
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF1E1E1E), Color(0xFF121212)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: FadeTransition(
                          opacity: _fadeAnimation,
                          child: _selectedMenu == 'Complaints'
                              ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Complaint Management',
                                    style: Theme.of(context).textTheme.headlineSmall,
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xFF1E1E1E),
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          spreadRadius: 1,
                                          blurRadius: 6,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton<String>(
                                        value: _filter,
                                        items: ['All', 'Escalated to HOD', 'Submitted', 'In Progress', 'Resolved', 'Rejected']
                                            .map((String value) => DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(
                                            value,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                        ))
                                            .toList(),
                                        onChanged: (String? newValue) {
                                          if (newValue != null) {
                                            setState(() {
                                              _filter = newValue;
                                              _animationController.reset();
                                              _animationController.forward();
                                            });
                                          }
                                        },
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          fontFamily: 'Poppins',
                                        ),
                                        icon: Icon(Icons.filter_list, color: Color(0xFFFFCA28)),
                                        dropdownColor: Color(0xFF1E1E1E),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              Expanded(
                                child: getFilteredComplaints().isEmpty
                                    ? Center(
                                  child: Text(
                                    'No complaints available',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                )
                                    : ListView.builder(
                                  itemCount: getFilteredComplaints().length,
                                  itemBuilder: (context, index) {
                                    final complaint = getFilteredComplaints()[index];
                                    return Card(
                                      elevation: 4,
                                      margin: EdgeInsets.symmetric(vertical: 8),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [Color(0xFF212121), Color(0xFF1E1E1E)],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius: BorderRadius.circular(16),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.2),
                                              spreadRadius: 1,
                                              blurRadius: 6,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: ListTile(
                                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                          title: Text(
                                            complaint['title'],
                                            style: Theme.of(context).textTheme.titleMedium,
                                          ),
                                          subtitle: Text(
                                            'Status: ${complaint['status']}',
                                            style: Theme.of(context).textTheme.bodyMedium,
                                          ),
                                          trailing: Text(
                                            'ID: ${complaint['studentId']}',
                                            style: Theme.of(context).textTheme.bodyMedium,
                                          ),
                                          onTap: () {
                                            Get.snackbar(
                                              complaint['title'],
                                              'Status: ${complaint['status']} | Student ID: ${complaint['studentId']}',
                                              backgroundColor: Color(0xFF1A237E),
                                              colorText: Colors.white,
                                              snackPosition: SnackPosition.TOP,
                                              borderRadius: 12,
                                              margin: EdgeInsets.all(16),
                                            );
                                          },
                                        ),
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
                                style: Theme.of(context).textTheme.headlineSmall,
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
                                child: Text('Add Student'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF1A237E),
                                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                              ),
                              SizedBox(height: 20),
                              Text('Student History', style: Theme.of(context).textTheme.headlineSmall),
                              Expanded(
                                child: _students.isEmpty
                                    ? Center(
                                  child: Text(
                                    'No students added yet',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                )
                                    : ListView.builder(
                                  itemCount: _students.length,
                                  itemBuilder: (context, index) {
                                    final student = _students[index];
                                    return Card(
                                      elevation: 4,
                                      margin: EdgeInsets.symmetric(vertical: 8),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [Color(0xFF212121), Color(0xFF1E1E1E)],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius: BorderRadius.circular(16),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.2),
                                              spreadRadius: 1,
                                              blurRadius: 6,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: ListTile(
                                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                          title: Text(
                                            student['name'],
                                            style: Theme.of(context).textTheme.titleMedium,
                                          ),
                                          subtitle: Text(
                                            'ID: ${student['studentId']} - ${student['time']}',
                                            style: Theme.of(context).textTheme.bodyMedium,
                                          ),
                                          trailing: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                icon: Icon(Icons.edit, color: Color(0xFFFFCA28)),
                                                onPressed: () => _editStudent(index),
                                              ),
                                              IconButton(
                                                icon: Icon(Icons.delete, color: Colors.redAccent),
                                                onPressed: () => _deleteStudent(index),
                                              ),
                                            ],
                                          ),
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
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                              SizedBox(height: 20),
                              _buildTextField(_batchIdController, 'Batch ID'),
                              SizedBox(height: 12),
                              _buildTextField(_batchNameController, 'Batch Name'),
                              SizedBox(height: 20),
                              ElevatedButton(
                                onPressed: _addBatch,
                                child: Text('Add Batch'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF1A237E),
                                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                              ),
                              SizedBox(height: 20),
                              Text('Batch History', style: Theme.of(context).textTheme.headlineSmall),
                              Expanded(
                                child: _batches.isEmpty
                                    ? Center(
                                  child: Text(
                                    'No batches added yet',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                )
                                    : ListView.builder(
                                  itemCount: _batches.length,
                                  itemBuilder: (context, index) {
                                    final batch = _batches[index];
                                    return Card(
                                      elevation: 4,
                                      margin: EdgeInsets.symmetric(vertical: 8),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [Color(0xFF212121), Color(0xFF1E1E1E)],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius: BorderRadius.circular(16),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.2),
                                              spreadRadius: 1,
                                              blurRadius: 6,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: ListTile(
                                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                          title: Text(
                                            batch['name'],
                                            style: Theme.of(context).textTheme.titleMedium,
                                          ),
                                          subtitle: Text(
                                            'ID: ${batch['batchId']} - ${batch['time']}',
                                            style: Theme.of(context).textTheme.bodyMedium,
                                          ),
                                          trailing: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                icon: Icon(Icons.edit, color: Color(0xFFFFCA28)),
                                                onPressed: () => _editBatch(index),
                                              ),
                                              IconButton(
                                                icon: Icon(Icons.delete, color: Colors.redAccent),
                                                onPressed: () => _deleteBatch(index),
                                              ),
                                            ],
                                          ),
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
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                              SizedBox(height: 20),
                              _buildTextField(_deptIdController, 'Department ID'),
                              SizedBox(height: 12),
                              _buildTextField(_deptNameController, 'Department Name'),
                              SizedBox(height: 20),
                              ElevatedButton(
                                onPressed: _addDepartment,
                                child: Text('Add Department'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF1A237E),
                                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                              ),
                              SizedBox(height: 20),
                              Text('Department History', style: Theme.of(context).textTheme.headlineSmall),
                              Expanded(
                                child: _departments.isEmpty
                                    ? Center(
                                  child: Text(
                                    'No departments added yet',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                )
                                    : ListView.builder(
                                  itemCount: _departments.length,
                                  itemBuilder: (context, index) {
                                    final dept = _departments[index];
                                    return Card(
                                      elevation: 4,
                                      margin: EdgeInsets.symmetric(vertical: 8),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [Color(0xFF212121), Color(0xFF1E1E1E)],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius: BorderRadius.circular(16),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.2),
                                              spreadRadius: 1,
                                              blurRadius: 6,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: ListTile(
                                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                          title: Text(
                                            dept['name'],
                                            style: Theme.of(context).textTheme.titleMedium,
                                          ),
                                          subtitle: Text(
                                            'ID: ${dept['deptId']} - ${dept['time']}',
                                            style: Theme.of(context).textTheme.bodyMedium,
                                          ),
                                          trailing: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                icon: Icon(Icons.edit, color: Color(0xFFFFCA28)),
                                                onPressed: () => _editDepartment(index),
                                              ),
                                              IconButton(
                                                icon: Icon(Icons.delete, color: Colors.redAccent),
                                                onPressed: () => _deleteDepartment(index),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          )
                              : Center(
                            child: Text(
                              'Coming Soon: $_selectedMenu',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ),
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

  Widget _buildTextField(TextEditingController controller, String label, {bool obscure = false}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: Colors.white70,
          fontFamily: 'Poppins',
        ),
        prefixIcon: Icon(
          obscure ? Icons.lock : Icons.text_fields,
          color: Color(0xFFFFCA28),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[800]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[800]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xFFFFCA28), width: 2),
        ),
        filled: true,
        fillColor: Color(0xFF1E1E1E),
        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        hintStyle: TextStyle(
          color: Colors.white38,
          fontFamily: 'Poppins',
        ),
      ),
      style: TextStyle(
        fontSize: 14,
        fontFamily: 'Poppins',
        color: Colors.white,
      ),
    );
  }
}