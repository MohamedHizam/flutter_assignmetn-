import 'package:elearnapp/models/user_model.dart';
import 'package:elearnapp/services/firestore_services.dart';
import 'package:elearnapp/utils/colors.dart';
import 'package:elearnapp/widgets/custom_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final studentIdController = TextEditingController();

  bool isLoading = true;
  UserModel? userData;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  void loadUser() async {
    final user = FirebaseAuth.instance.currentUser;

    var data = await FirestoreService().getUser(user!.uid);

    userData = data;

    nameController.text = data!.name;
    emailController.text = data.email;
    studentIdController.text = data.studentId;

    setState(() => isLoading = false);
  }

  void updateProfile() async {
    setState(() => isLoading = true);

    await FirestoreService().updateUser(
      UserModel(
        id: userData!.id,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        studentId: studentIdController.text.trim(),
      ),
    );

    setState(() => isLoading = false);
    Navigator.pop(context);
  }

  Widget simpleField(TextEditingController controller) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        decoration: const InputDecoration(
          border: InputBorder.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        foregroundColor: AppColors.background,
        title: const Text(
          "Edit Profile",
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Name",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            simpleField(nameController),
            SizedBox(height: 15),
            Text(
              "Email",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            simpleField(emailController),
            SizedBox(height: 15),
            Text(
              "Student ID",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            simpleField(studentIdController),
            SizedBox(height: 30),
            CustomButton(
              text: "Update",
              isLoading: isLoading,
              onPressed: updateProfile,
            )
          ],
        ),
      ),
    );
  }
}
