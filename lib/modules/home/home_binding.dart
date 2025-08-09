// Import necessary packages and files.
import 'package:get/get.dart';
import 'view_models/home_viewmodel.dart';

// This binding class is responsible for creating the HomeViewModel
// when the HomeView is loaded.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Get.lazyPut() is an efficient way to create the ViewModel.
    // It will only be instantiated when it is first needed by the view.
    Get.lazyPut<HomeViewModel>(() => HomeViewModel());
  }
}