// Import necessary packages and files.
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mutual_fund_app/data/repositories/auth_repository.dart';
// We no longer need AppRoutes here since we are just going back.

// The SignupViewModel handles all business logic for the SignupView.
class SignupViewModel extends GetxController {
  // --- DEPENDENCIES ---
  final AuthRepository authRepository = AuthRepository();

  // --- STATE VARIABLES ---
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final RxBool isLoading = false.obs;

  // --- LOGIC METHODS ---
  void signup() async {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    // --- Input Validation ---
    if (name.isEmpty) {
      Get.snackbar('Invalid Input', 'Please enter your full name.');
      return;
    }
    if (email.isEmpty || !GetUtils.isEmail(email)) {
      Get.snackbar('Invalid Input', 'Please enter a valid email address.');
      return;
    }
    if (password.length < 6) {
      Get.snackbar('Invalid Input', 'Password must be at least 6 characters long.');
      return;
    }
    if (password != confirmPassword) {
      Get.snackbar('Password Mismatch', 'The passwords do not match.');
      return;
    }

    isLoading.value = true;
    try {
      // Call the signup method from the repository.
      await authRepository.signup(name, email, password);

      // --- NAVIGATION FIX ---
      // Instead of navigating to the home page, go back to the login screen.
      Get.back();

      // Show a success message to the user.
      Get.snackbar(
        "Account Created",
        "Your account has been created successfully. Please log in.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

    } on FirebaseAuthException catch (e) {
      // Handle specific Firebase errors.
      String errorMessage = 'An error occurred. Please try again.';
      if (e.code == 'email-already-in-use') {
        errorMessage = 'The email address is already in use by another account.';
      } else if (e.code == 'weak-password') {
        errorMessage = 'The password provided is too weak.';
      }
      Get.snackbar("Sign-up Failed", errorMessage, backgroundColor: Colors.red, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("Sign-up Failed", "An unexpected error occurred.", backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  // --- LIFECYCLE METHODS ---
  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
