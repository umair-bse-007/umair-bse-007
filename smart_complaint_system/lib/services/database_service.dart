import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/complaint.dart';
import '../models/comment.dart';
import '../models/department.dart';
import '../models/batch.dart';

class DatabaseService {
  final supabase = Supabase.instance.client;

  Future<void> submitComplaint({
    required String title,
    required String description,
    String? mediaUrl,
  }) async {
    final user = supabase.auth.currentUser!;
    final studentData = await supabase
        .from('users')
        .select('batch_id, batch { advisor_id }')
        .eq('id', user.id)
        .single();
    await supabase.from('complaints').insert({
      'student_id': user.id,
      'batch_id': studentData['batch_id'],
      'advisor_id': studentData['batch']['advisor_id'],
      'title': title,
      'description': description,
      'media_url': mediaUrl,
      'status': 'Submitted',
    });
  }

  Future<List<Complaint>> getComplaintsForUser(String role) async {
    final userId = supabase.auth.currentUser!.id;
    var query = supabase.from('complaints').select();
    if (role == 'student') {
      query = query.eq('student_id', userId);
    } else if (role == 'advisor') {
      query = query.eq('advisor_id', userId);
    } else if (role == 'hod') {
      query = query.eq('hod_id', userId).eq('status', 'Escalated to HOD');
    }
    final data = await query;
    return data.map((e) => Complaint.fromJson(e)).toList();
  }

  Future<void> updateComplaintStatus(String complaintId, String status, {String? comment}) async {
    await supabase
        .from('complaints')
        .update({'status': status, 'updated_at': DateTime.now().toIso8601String()})
        .eq('id', complaintId);
    if (comment != null && comment.isNotEmpty) {
      await supabase.from('comments').insert({
        'complaint_id': complaintId,
        'user_id': supabase.auth.currentUser!.id,
        'comment': comment,
      });
    }
  }

  Future<void> escalateComplaint(String complaintId, String hodId, String comment) async {
    await supabase
        .from('complaints')
        .update({
      'status': 'Escalated to HOD',
      'hod_id': hodId,
      'updated_at': DateTime.now().toIso8601String()
    })
        .eq('id', complaintId);
    if (comment.isNotEmpty) {
      await supabase.from('comments').insert({
        'complaint_id': complaintId,
        'user_id': supabase.auth.currentUser!.id,
        'comment': comment,
      });
    }
  }

  Future<List<Comment>> getComments(String complaintId) async {
    final data = await supabase
        .from('comments')
        .select()
        .eq('complaint_id', complaintId)
        .order('created_at');
    return data.map((e) => Comment.fromJson(e)).toList();
  }

  Future<void> addDepartment(String name, String? hodId) async {
    await supabase.from('departments').insert({
      'name': name,
      'hod_id': hodId,
    });
  }

  Future<void> addBatch(String name, String departmentId, String? advisorId) async {
    await supabase.from('batches').insert({
      'name': name,
      'department_id': departmentId,
      'advisor_id': advisorId,
    });
  }

  Future<List<Department>> getDepartments() async {
    final data = await supabase.from('departments').select();
    return data.map((e) => Department.fromJson(e)).toList();
  }

  Future<List<Batch>> getBatches() async {
    final data = await supabase.from('batches').select();
    return data.map((e) => Batch.fromJson(e)).toList();
  }
}