import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/course_model.dart';
import '../models/registration_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> createUser(UserModel user) async {
    await _db.collection('users').doc(user.id).set(user.toMap());
  }

  Future<UserModel?> getUser(String userId) async {
    var doc = await _db.collection('users').doc(userId).get();

    if (doc.exists && doc.data() != null) {
      return UserModel.fromMap(doc.data()!, doc.id);
    }

    return null;
  }

  Future<void> updateUser(UserModel user) async {
    await _db.collection('users').doc(user.id).update({
      'name': user.name,
      'email': user.email,
      'studentId': user.studentId,
    });
  }

  Stream<List<CourseModel>> getCourses() {
    return _db.collection('courses').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => CourseModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  Future<CourseModel?> getCourseById(String courseId) async {
    var doc = await _db.collection('courses').doc(courseId).get();

    if (doc.exists && doc.data() != null) {
      return CourseModel.fromMap(doc.data()!, doc.id);
    }

    return null;
  }

  Future<void> registerCourse(RegistrationModel registration) async {
    await _db.collection('registrations').add(registration.toMap());
  }

  Stream<List<RegistrationModel>> getUserRegistrations(String userId) {
    return _db
        .collection('registrations')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => RegistrationModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  Future<void> deleteRegistration(String id) async {
    await _db.collection('registrations').doc(id).delete();
  }
}
