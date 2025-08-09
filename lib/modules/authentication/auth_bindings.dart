// Import the GetX package for dependency injection.
import 'package:get/get.dart';
import 'package:mutual_fund_app/modules/authentication/view_models/signup_viewmodel.dart';

// Import the ViewModel that this binding will manage.
// This file will be created in the next step.
import 'view_models/login_viewmodel.dart';

// AuthBinding class is responsible for setting up the dependencies
// for the authentication routes (Login, Signup, etc.).
class AuthBinding extends Bindings {
  // The dependencies method is called by GetX to set up the controllers.
  @override
  void dependencies() {
    // We use Get.lazyPut() to lazily instantiate our LoginViewModel.
    // This means the LoginViewModel will only be created when it is first needed,
    // which is an efficient way to manage memory.
    Get.lazyPut<LoginViewModel>(() => LoginViewModel());

    // If we had a SignupViewModel, we would register it here as well.
    Get.lazyPut<SignupViewModel>(() => SignupViewModel());
  }
}
