class User {
  final String id;
  final String email;
  final String role;
  final String? batchId;
  final String? departmentId;
  final String? studentId;
  final String name;

  User({
    required this.id,
    required this.email,
    required this.role,
    this.batchId,
    this.departmentId,
    this.studentId,
    required this.name,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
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