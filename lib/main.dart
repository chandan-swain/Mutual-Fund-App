// Import the necessary packages.
// 'flutter/material.dart' is for the core Flutter UI components.
// 'get/get.dart' is for the GetX state management and routing library.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Import the route and page configuration files we will create later.
import 'app/app_pages.dart';
import 'app/app_routes.dart';

import 'package:firebase_core/firebase_core.dart'; // Import Firebase Core

// The main function is the starting point for all Flutter apps.
// Make the main function async to use 'await'.
void main() async {
  // Ensure that Flutter's widget binding is initialized.
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase.
  await Firebase.initializeApp();
  // Run the app.
  runApp(const MyApp());
}
// MyApp is the root widget of your application.
class MyApp extends StatelessWidget {
  // The const constructor makes the widget immutable.
  const MyApp({super.key});

  // The build method describes the part of the user interface represented by this widget.
  @override
  Widget build(BuildContext context) {
    // We use GetMaterialApp instead of MaterialApp to enable GetX features.
    return GetMaterialApp(
      // The title of the application, used by the device's task switcher.
      title: 'Mutual Fund App',

      // This removes the debug banner from the top-right corner of the screen.
      debugShowCheckedModeBanner: false,

      // Define the app's theme data, like colors and fonts.
      theme: ThemeData(
        // Set the primary color swatch for the app.
        primarySwatch: Colors.deepPurple,
        // Set the visual density for a compact layout.
        visualDensity: VisualDensity.adaptivePlatformDensity,
        // Define a default app bar theme.
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          elevation: 0, // No shadow for a flat look.
        ),
      ),

      // Set the initial route of the application.
      // We'll start with the login screen.
      initialRoute: AppRoutes.LOGIN,

      // GetPages provides the list of all named routes and their corresponding pages.
      // This list will be defined in the 'app_pages.dart' file.
      getPages: AppPages.routes,
    );
  }
}
