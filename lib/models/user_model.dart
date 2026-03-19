class UserModel {
  final String id;
  final String name;
  final String email;
  final String studentId;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.studentId,
  });

  factory UserModel.fromMap(Map<String, dynamic> data, String documentId) {
    return UserModel(
      id: documentId,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      studentId: data['studentId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'studentId': studentId,
    };
  }
}
