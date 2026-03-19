import 'package:flutter/material.dart';
import '../../models/course_model.dart';

class CourseDetailsScreen extends StatelessWidget {
  final CourseModel course;

  const CourseDetailsScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(course.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Course: ${course.name}",
                style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text("Description: ${course.description}"),
            const SizedBox(height: 10),
            Text("Lecturer: ${course.lecturer}"),
          ],
        ),
      ),
    );
  }
}
