class CourseModel {
  final String id;
  final String name;
  final String description;
  final String lecturer;

  CourseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.lecturer,
  });

  factory CourseModel.fromMap(Map<String, dynamic> data, String documentId) {
    return CourseModel(
      id: documentId,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      lecturer: data['lecturer'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'lecturer': lecturer,
    };
  }
}
