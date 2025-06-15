class AppUser {
  final String id;
  final String email;
  final String role;
  final String? batchId;
  final String? departmentId;
  final String? studentId;
  final String name;

  AppUser({
    required this.id,
    required this.email,
    required this.role,
    this.batchId,
    this.departmentId,
    this.studentId,
    required this.name,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'],
      email: json['email'],
      role: json['role'],
      batchId: json['batch_id'],
      departmentId: json['department_id'],
      studentId: json['student_id'],
      name: json['name'],
    );
  }
}