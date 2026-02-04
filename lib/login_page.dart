import 'package:demo_project/get_data_page.dart';
import 'package:demo_project/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LogInScreen extends StatelessWidget {
  LogInScreen({super.key});

  final LoginController controller = Get.put(LoginController());
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              textField(
                controller: controller.emailController,
                title: 'Email',
                validator: (v) => controller.validateEmail(v!),
                obscureText: true,
              ),

              const SizedBox(height: 10),

              textField(
                controller: controller.passwordController,
                title: 'PassWord',
                validator: (v) => controller.validatePassword(v!),
                obscureText: true,
              ),

              const SizedBox(height: 20),

              GestureDetector(
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => GetDataPage()),
                    );
                    controller.clear();
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.amber,
                  ),
                  child: const Center(
                    child: Text('Login', style: TextStyle(color: Colors.black)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget textField({
    required String title,
    required TextEditingController controller,

    required String? Function(String?) validator,
    bool obscureText = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(hintText: title),

      validator: validator,
    );
  }
}
