import 'package:elearnapp/models/user_model.dart';
import 'package:elearnapp/services/auth_services.dart';
import 'package:elearnapp/services/firestore_services.dart';
import 'package:elearnapp/widgets/custom_button.dart';
import 'package:elearnapp/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import '../utils/colors.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final studentIdController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  void register() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        studentIdController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() => isLoading = true);

    var user = await AuthService().register(
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    if (user != null) {
      UserModel newUser = UserModel(
        id: user.uid,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        studentId: studentIdController.text.trim(),
      );

      await FirestoreService().createUser(newUser);

      Navigator.pop(context);
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Register"),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: nameController,
              hint: "Name",
              icon: Icons.person,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              controller: emailController,
              hint: "Email",
              icon: Icons.email,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              controller: studentIdController,
              hint: "Student ID",
              icon: Icons.badge,
            ),
            const SizedBox(height: 10),
            CustomTextField(
              controller: passwordController,
              hint: "Password",
              icon: Icons.lock,
              isPassword: true,
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: "Register",
              isLoading: isLoading,
              onPressed: register,
            ),
          ],
        ),
      ),
    );
  }
}
