// Import the GetX package for routing.
import 'package:get/get.dart';
// Import all the necessary route names.
import 'app_routes.dart';

// Import all the view files for your screens.
import '../modules/authentication/views/login_view.dart';
import '../modules/authentication/views/signup_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/mutual_fund_list/views/fund_list_view.dart';
import '../modules/fund_details/views/fund_details_view.dart';
import '../modules/cart/views/cart_view.dart';
import '../modules/checkout/views/checkout_view.dart';

// Import all the binding files for dependency injection.
import '../modules/authentication/auth_bindings.dart';
import '../modules/fund_details/fund_details_binding.dart';
import '../modules/home/home_binding.dart';
import '../modules/mutual_fund_list/fund_list_binding.dart';


// This class holds the configuration for all the pages/routes in the app.
class AppPages {
  // A private constructor to prevent instantiation.
  AppPages._();

  // The initial route to be loaded when the app starts.
  static const INITIAL = AppRoutes.LOGIN;

  // A list of GetPage objects, where each object defines a route,
  // its corresponding UI (page), and its dependencies (binding).
  static final routes = [
    // Authentication Routes
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.SIGNUP,
      page: () => const SignupView(),
      binding: AuthBinding(),
    ),

    // Main App Routes
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.FUND_LIST,
      page: () => const FundListView(),
      binding: FundListBinding(),
    ),
    GetPage(
      name: AppRoutes.FUND_DETAILS,
      page: () => const FundDetailsView(),
      binding: FundDetailsBinding(), // This line fixes the error.
    ),

    // Cart and Checkout Routes
    GetPage(
      name: AppRoutes.CART,
      page: () => const CartView(),
      // CartViewModel is put directly, so a binding might not be needed here
      // unless more complex dependencies arise.
    ),
    GetPage(
      name: AppRoutes.CHECKOUT,
      page: () => const CheckoutView(),
    ),
  ];
}
