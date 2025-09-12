import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Authentication/auth_controller.dart';
import 'Sign_up.dart';
import '../Widgets/Textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final AuthController authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Positioned(
              top: 30,
              left: 170,
              child: Text(
                "Login",
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(90)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 100),
                      ManyWidgets.buildTextField(email, "Enter your email"),
                      SizedBox(height: 50),
                      ManyWidgets.buildTextField(password, "Enter password", obscure: true),
                      SizedBox(height: 240),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                          onPressed: () {
                            if (email.text.isEmpty || password.text.isEmpty) {
                              Get.snackbar("Error", "Email & Password required",
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.red,
                                  colorText: Colors.white);
                            } else {
                              authController.signIn(email.text.trim(), password.text.trim());
                            }
                          },


                          child: Text("Login", style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      SizedBox(height: 20),
                      TextButton(
                        onPressed: () {
                          Get.to(() => Sign_up(),
                              transition: Transition.fadeIn,
                              duration: Duration(milliseconds: 400));
                        },
                        child: Text("Don't have an account? Sign Up",
                            style: TextStyle(color: Colors.black)),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }



}
