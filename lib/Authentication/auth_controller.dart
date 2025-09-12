import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../Pages/newpage.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> signUp(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
          email: email, password: password);

      Get.snackbar("Success", "Account created successfully");
      Get.offAll(() => newpage());
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Signup failed",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor:  Color.fromARGB(255, 255, 0, 0),
          colorText:  Color.fromARGB(255, 255, 255, 255));
    }
  }

  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
          email: email, password: password);

      Get.snackbar("Success", "Logged in successfully");
      Get.offAll(() => newpage());
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Login failed",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color.fromARGB(255, 255, 0, 0),
          colorText: const Color.fromARGB(255, 255, 255, 255));
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    Get.snackbar("Info", "Logged out");
  }
}
