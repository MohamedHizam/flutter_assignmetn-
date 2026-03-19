import 'package:elearnapp/models/user_model.dart';
import 'package:elearnapp/services/firestore_services.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  final UserModel userData;

  const EditProfileScreen({super.key, required this.userData});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController studentIdController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.userData.name);
    studentIdController =
        TextEditingController(text: widget.userData.studentId);
  }

  void updateProfile() async {
    UserModel updatedUser = UserModel(
      id: widget.userData.id,
      name: nameController.text,
      email: widget.userData.email,
      studentId: studentIdController.text,
    );

    await FirestoreService().updateUser(updatedUser);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile Updated")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Name")),
            TextField(
                controller: studentIdController,
                decoration: const InputDecoration(labelText: "Student ID")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateProfile,
              child: const Text("Update"),
            )
          ],
        ),
      ),
    );
  }
}
