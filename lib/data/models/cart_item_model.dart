// Import the MutualFund model as a reference.
import 'mutual_fund_model.dart';

// Defines the structure for an item in the user's shopping cart.
class CartItem {
  // --- PROPERTIES ---
  final String id; // A unique ID for the cart item itself.
  final MutualFund fund; // The mutual fund that was added.
  // You could add more properties here later, like:
  // final double investmentAmount;
  // final int quantity;

  // --- CONSTRUCTOR ---
  CartItem({
    required this.id,
    required this.fund,
  });
}
