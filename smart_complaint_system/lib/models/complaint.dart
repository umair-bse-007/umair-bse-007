class Complaint {
  final String id;
  final String studentId;
  final String batchId;
  final String advisorId;
  final String? hodId;
  final String title;
  final String description;
  final String? mediaUrl;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Complaint({
    required this.id,
    required this.studentId,
    required this.batchId,
    required this.advisorId,
    this.hodId,
    required this.title,
    required this.description,
    this.mediaUrl,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['id'],
      studentId: json['student_id'],
      batchId: json['batch_id'],
      advisorId: json['advisor_id'],
      hodId: json['hod_id'],
      title: json['title'],
      description: json['description'],
      mediaUrl: json['media_url'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}