// Import necessary packages and files.
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_routes.dart';
import '../../../data/repositories/auth_repository.dart';

// The LoginViewModel handles all business logic for the LoginView.
class LoginViewModel extends GetxController {
  // --- DEPENDENCIES ---
  final AuthRepository authRepository = AuthRepository();

  // --- STATE VARIABLES ---
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final RxBool isLoading = false.obs;

  // --- LOGIC METHODS ---
  void login() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // --- Input Validation ---
    if (email.isEmpty || !GetUtils.isEmail(email)) {
      Get.snackbar('Invalid Input', 'Please enter a valid email address.');
      return;
    }
    if (password.isEmpty) {
      Get.snackbar('Invalid Input', 'Password cannot be empty.');
      return;
    }

    isLoading.value = true;
    try {
      // Attempt to log in using the repository.
      await authRepository.login(email, password);

      // IMPORTANT: Navigation only happens on a successful login.
      Get.offAllNamed(AppRoutes.HOME);

    } on FirebaseAuthException catch (e) {
      // --- ENHANCED ERROR HANDLING ---
      // This block now checks for specific Firebase error codes.
      String errorMessage = 'An unknown error occurred. Please try again.';

      if (e.code == 'user-not-found') {
        errorMessage = 'This email is not registered. Please sign up.';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Incorrect password. Please try again.';
      } else if (e.code == 'invalid-credential') {
        // This is a more modern, generic error for security reasons.
        errorMessage = 'Invalid email or password.';
      }

      Get.snackbar(
        "Login Failed",
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } catch (e) {
      // Catch any other unexpected errors.
      Get.snackbar(
        "Login Failed",
        "An unexpected error occurred.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      // This will always run, whether the login succeeds or fails.
      isLoading.value = false;
    }
  }

  // --- LIFECYCLE METHODS ---
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
