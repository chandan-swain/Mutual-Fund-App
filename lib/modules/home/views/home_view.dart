// Import necessary packages and files.
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_routes.dart';
import '../view_models/home_viewmodel.dart';

// The HomeView is the main screen displayed after a user logs in.
class HomeView extends GetView<HomeViewModel> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeViewModel());

    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text('Welcome, ${controller.userName.value}')),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: controller.logout,
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Explore Mutual Funds',
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // This button navigates to the separate fund list screen.
              ElevatedButton.icon(
                icon: const Icon(Icons.list_alt),
                label: const Text('Browse All Funds'),
                onPressed: () {
                  // Use GetX to navigate to the FUND_LIST route.
                  Get.toNamed(AppRoutes.FUND_LIST);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
