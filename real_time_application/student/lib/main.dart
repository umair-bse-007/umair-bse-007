import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/login_screen.dart';
import 'screens/task_list_screen.dart';
import 'screens/progress_screen.dart';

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
      title: 'Student App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/student_dashboard': (context) => const StudentDashboard(),
        '/tasks': (context) => const TaskListScreen(),
        '/progress': (context) => const ProgressScreen(),
      },
    );
  }
}

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Dashboard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/tasks'),
              child: const Text('View Tasks'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/progress'),
              child: const Text('View Progress'),
            ),
          ],
        ),
      ),
    );
  }
}