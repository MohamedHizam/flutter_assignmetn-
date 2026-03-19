class RegistrationModel {
  final String id;
  final String userId;
  final String courseId;
  final String grade;

  RegistrationModel({
    required this.id,
    required this.userId,
    required this.courseId,
    required this.grade,
  });

  factory RegistrationModel.fromMap(
      Map<String, dynamic> data, String documentId) {
    return RegistrationModel(
      id: documentId,
      userId: data['userId'] ?? '',
      courseId: data['courseId'] ?? '',
      grade: data['grade'] ?? 'Not Graded',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'courseId': courseId,
      'grade': grade,
    };
  }
}
