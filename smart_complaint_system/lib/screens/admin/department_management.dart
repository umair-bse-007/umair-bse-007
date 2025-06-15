import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../services/database_service.dart';

class DepartmentManagementScreen extends StatefulWidget {
  @override
  _DepartmentManagementScreenState createState() =>
      _DepartmentManagementScreenState();
}

class _DepartmentManagementScreenState extends State<DepartmentManagementScreen> {
  final _nameController = TextEditingController();
  final DatabaseService _databaseService = DatabaseService();

  Future<void> _addDepartment() async {
    if (_nameController.text.isNotEmpty) {
      try {
        await _databaseService.addDepartment(_nameController.text, null);
        _nameController.clear();
        Get.snackbar('Success', 'Department added', backgroundColor: Colors.green);
      } catch (e) {
        Get.snackbar('Error', 'Failed to add department', backgroundColor: Colors.red);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Manage Departments')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Department Name'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _addDepartment,
              child: Text('Add Department'),
            ),
            Expanded(
              child: StreamBuilder(
                stream: _databaseService.getDepartments().asStream(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
                  final departments = snapshot.data!;
                  return ListView.builder(
                    itemCount: departments.length,
                    itemBuilder: (context, index) {
                      final dept = departments[index];
                      return ListTile(
                        title: Text(dept.name),
                        trailing: IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () async {
                            await Supabase.instance.client
                                .from('departments')
                                .delete()
                                .eq('id', dept.id);
                            Get.snackbar('Success', 'Department deleted', backgroundColor: Colors.green);
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}