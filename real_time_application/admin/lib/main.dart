import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/login_screen.dart';
import 'screens/student_management_screen.dart';
import 'screens/task_assignment_screen.dart';
import 'screens/reports_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://xtagdwlgejapeneiwdex.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inh0YWdkd2xnZWphcGVuZWl3ZGV4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDc1NjYxMzgsImV4cCI6MjA2MzE0MjEzOH0.8maRnW1sIRhg3f_gmtH_3Ei98-UbLs0om_klzId--o4',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/admin_dashboard': (context) => const AdminDashboard(),
        '/student_management': (context) => const StudentManagementScreen(),
        '/task_assignment': (context) => const TaskAssignmentScreen(),
        '/reports': (context) => const ReportsScreen(),
      },
    );
  }
}

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/student_management'),
              child: const Text('Manage Students'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/task_assignment'),
              child: const Text('Assign Task'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/reports'),
              child: const Text('View Reports'),
            ),
          ],
        ),
      ),
    );
  }
}