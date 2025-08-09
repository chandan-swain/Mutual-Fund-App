// Import necessary packages and models.
import 'package:get/get.dart';
import 'package:uuid/uuid.dart'; // For generating unique IDs.
import '../../../data/models/cart_item_model.dart';
// Hide the incorrect 'CartItem' definition from this import to resolve the conflict.
import '../../../data/models/mutual_fund_model.dart' hide CartItem;

// Manages the state of the shopping cart globally.
class CartViewModel extends GetxController {
  // --- STATE VARIABLES ---

  // A reactive list to hold the items in the cart.
  final RxList<CartItem> cartItems = <CartItem>[].obs;

  // A utility for creating unique IDs.
  final Uuid _uuid = const Uuid();

  // --- COMPUTED PROPERTIES ---

  // A computed property to get the total number of items in the cart.
  int get itemCount => cartItems.length;

  // --- LOGIC METHODS ---

  // Method to add a mutual fund (a specific date's NAV) to the cart.
  void addToCart(MutualFund fund) {
    // Check if the fund (identified by its date) is already in the cart.
    if (cartItems.any((item) => item.fund.id == fund.id)) {
      Get.snackbar(
        'Already in Cart',
        // --- FIX: Use fund.date as the identifier in the message ---
        'The NAV for ${fund.date} is already in your cart.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Create a new CartItem with a unique ID.
    final newItem = CartItem(id: _uuid.v4(), fund: fund);
    cartItems.add(newItem);

    Get.snackbar(
      'Added to Cart',
      'Added NAV for ${fund.date} to your cart.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Method to remove an item from the cart.
  void removeFromCart(String cartItemId) {
    cartItems.removeWhere((item) => item.id == cartItemId);
  }
}
