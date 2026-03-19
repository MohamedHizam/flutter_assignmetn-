import 'package:elearnapp/models/registration_model.dart';
import 'package:elearnapp/screens/login_screen.dart';
import 'package:elearnapp/screens/my_course_screen.dart';
import 'package:elearnapp/screens/profile_screen.dart';
import 'package:elearnapp/services/firestore_services.dart';
import 'package:elearnapp/utils/colors.dart';
import 'package:elearnapp/widgets/course_card.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchText = "";

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.book, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MyCoursesScreen()),
          );
        },
      ),
      backgroundColor: const Color(0xFFF3F0FF),
      appBar: AppBar(
        foregroundColor: AppColors.background,
        title: const Text(
          "Courses",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: "Search courses...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder(
              stream: FirestoreService().getCourses(),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text("No courses available"),
                  );
                }

                var courses = snapshot.data!;

                var filteredCourses = courses.where((course) {
                  return course.name.toLowerCase().contains(searchText);
                }).toList();

                return ListView.builder(
                  padding: const EdgeInsets.all(15),
                  itemCount: filteredCourses.length,
                  itemBuilder: (context, index) {
                    var course = filteredCourses[index];

                    return CourseCard(
                      course: course,
                      onRegister: () async {
                        RegistrationModel reg = RegistrationModel(
                          id: '',
                          userId: user!.uid,
                          courseId: course.id,
                          grade: 'Not Graded',
                        );

                        await FirestoreService().registerCourse(reg);

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "${course.name} Registered Successfully",
                                style:
                                    const TextStyle(color: AppColors.success),
                              ),
                            ),
                          );
                        }
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
