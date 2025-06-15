class Comment {
  final String id;
  final String complaintId;
  final String userId;
  final String comment;
  final DateTime createdAt;

  Comment({
    required this.id,
    required this.complaintId,
    required this.userId,
    required this.comment,
    required this.createdAt,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'],
      complaintId: json['complaint_id'],
      userId: json['user_id'],
      comment: json['comment'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}