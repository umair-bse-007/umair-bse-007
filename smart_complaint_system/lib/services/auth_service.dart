import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  Future<AppUser?> login(String emailOrStudentId, String password, bool isStudent) async {
    try {
      print('Login attempt: emailOrStudentId=$emailOrStudentId, isStudent=$isStudent');
      if (isStudent) {
        final userData = await supabase
            .from('users')
            .select()
            .eq('student_id', emailOrStudentId)
            .eq('role', 'student')
            .single();
        print('Student data: $userData');
        final response = await supabase.auth.signInWithPassword(
          email: userData['email'],
          password: password,
        );
        print('signInWithPassword response: ${response.user?.id}');
        return AppUser.fromJson(userData);
      } else {
        final response = await supabase.auth.signInWithPassword(
          email: emailOrStudentId,
          password: password,
        );
        print('signInWithPassword response: ${response.user?.id}');
        final userData = await supabase
            .from('users')
            .select()
            .eq('id', response.user!.id)
            .single();
        print('User data: $userData');
        return AppUser.fromJson(userData);
      }
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }

  Future<void> addStudent({
    required String email,
    required String password,
    required String name,
    required String studentId,
    String? batchId,
    String? departmentId,
  }) async {
    try {
      print('Adding student: email=$email, studentId=$studentId');
      final response = await supabase.auth.signUp(
        email: email,
        password: password,
      );
      await supabase.from('users').insert({
        'id': response.user!.id,
        'email': email,
        'role': 'student',
        'student_id': studentId,
        'name': name,
        'batch_id': batchId,
        'department_id': departmentId,
      });
      print('Student added: ${response.user!.id}');
    } catch (e) {
      print('Add student error: $e');
      throw e;
    }
  }
}