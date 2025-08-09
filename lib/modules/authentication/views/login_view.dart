// Import necessary packages and files.
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mutual_fund_app/modules/authentication/view_models/login_viewmodel.dart';
import '../../../app/app_routes.dart';

class LoginView extends GetView<LoginViewModel> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
      ),
      // This combination of widgets ensures the content is vertically centered
      // and becomes scrollable when the keyboard appears or on smaller screens.
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                // The content's minimum height is set to the screen's height.
                minHeight: constraints.maxHeight,
              ),
              // The Padding and Column are now direct children.
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                // This Column now correctly expands to the minHeight of the
                // ConstrainedBox, allowing mainAxisAlignment to work perfectly.
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Title for better UI
                    const Text(
                      'Welcome Back',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 40),
                    TextField(
                      controller: controller.emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: controller.passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock_outline),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Obx(() {
                      return controller.isLoading.value
                          ? const Center(child: CircularProgressIndicator())
                          : ElevatedButton(
                              onPressed: controller.login,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Login', style: TextStyle(fontSize: 16)),
                            );
                    }),
                    const SizedBox(height: 20),
                    // --- NAVIGATION TO SIGN UP SCREEN ---
                    TextButton(
                      onPressed: () {
                        // Prevents multiple taps while navigating.
                        if (Get.isSnackbarOpen) return;
                        Get.toNamed(AppRoutes.SIGNUP);
                      },
                      child: const Text("Don't have an account? Sign Up"),
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
