// This class is not meant to be instantiated, so we make it abstract.
abstract class AppRoutes {
  // We define a private constructor to prevent instantiation.
  AppRoutes._();

  // Route for the initial login screen.
  static const LOGIN = '/login';

  // Route for the user registration/signup screen.
  static const SIGNUP = '/signup';

  // Route for the main home screen after login.
  static const HOME = '/home';

  // Route for the list of all mutual funds.
  static const FUND_LIST = '/fund-list';

  // --- NEWLY ADDED ROUTE ---
  // Route for viewing the details of a specific mutual fund.
  static const FUND_DETAILS = '/fund-details';

  // Route for the user's cart/watchlist.
  static const CART = '/cart';

  // Route for the checkout/investment screen.
  static const CHECKOUT = '/checkout';
}
