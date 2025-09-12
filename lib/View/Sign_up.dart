import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:login_ui/Widgets/Textfield.dart';
import '../Authentication/auth_controller.dart';
import '../Pages/newpage.dart';
import 'Login_Page.dart';

class Sign_up extends StatefulWidget {
  const Sign_up({super.key});

  @override
  State<Sign_up> createState() => _Sign_upState();
}

class _Sign_upState extends State<Sign_up> {
  final TextEditingController firstname = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confrimpassword = TextEditingController();

  final AuthController authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Container(color: Colors.black),
            Positioned(
              top: 30,
              left: 160,
              child: Text("Sign Up",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 30)),
            ),
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(90)),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        SizedBox(height: 50),
                        ManyWidgets.buildTextField(firstname, "Enter your Name"),
                        SizedBox(height: 20),
                        ManyWidgets.buildTextField(email, "Enter your email"),
                        SizedBox(height: 20),
                        ManyWidgets.buildTextField(password, "Enter password",
                            obscure: true),
                        SizedBox(height: 20),
                        ManyWidgets.buildTextField(confrimpassword, "Confirm password",
                            obscure: true),
                        SizedBox(height: 130),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black),
                            onPressed: () {
                              if (firstname.text.isEmpty ||
                                  email.text.isEmpty ||
                                  password.text.isEmpty ||
                                  confrimpassword.text.isEmpty) {
                                Get.snackbar("Error", "Please fill all fields");
                                return;
                              }

                              if (password.text.trim() != confrimpassword.text.trim()) {
                                Get.snackbar("Error", "Passwords do not match");
                                return;
                              }

                              authController.signUp(email.text.trim(), password.text.trim());
                            },

                            child: Text("Sign Up",
                                style: TextStyle(color: Colors.white)),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextButton(
                          onPressed: () {
                            Get.to(() => LoginPage(),
                                transition: Transition.fadeIn,
                                duration: Duration(milliseconds: 400));
                          },
                          child: Text("I have an account? Sign In",
                              style: TextStyle(color: Colors.black)),
                        ),
                      ],
                    ),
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
