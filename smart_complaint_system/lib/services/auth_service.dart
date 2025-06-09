import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  Future<User?> loginStudent(String studentId, String password) async {
    try {
      final response = await supabase.rpc('login_student', params: {
        'student_id': studentId,
        'password': password, // Replace with proper hashing in production
      });
      return User.fromJson(response);
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }

  Future<User?> loginAdminAdvisorHod(String email, String password) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final userData = await supabase
          .from('users')
          .select()
          .eq('id', response.user!.id)
          .single();
      return User.fromJson(userData);
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }

  Future<void> signUp(String email, String password, String role, String name,
      {String? studentId, String? batchId, String? departmentId}) async {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );
    await supabase.from('users').insert({
      'id': response.user!.id,
      'email': email,
      'role': role,
      'name': name,
      'student_id': studentId,
      'batch_id': batchId,
      'department_id': departmentId,
    });
  }
}