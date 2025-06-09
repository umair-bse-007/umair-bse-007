import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://zffmkghcfnaupdaoxxlg.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InpmZm1rZ2hjZm5hdXBkYW94eGxnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDkzOTQwMDksImV4cCI6MjA2NDk3MDAwOX0.NGqyZMx8I3-FrWdqSVdKkw5_r87I9e246kaG0MaM_Mc',
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Smart Complaint System',
      theme: ThemeData(
        primarySwatch: Colors.teal, // Based on your past preference for teal
        scaffoldBackgroundColor: Colors.grey[200],
      ),
      home: LoginScreen(),
    );
  }
}