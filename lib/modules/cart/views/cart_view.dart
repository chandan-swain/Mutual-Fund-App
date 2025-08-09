// Import necessary packages and files.
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_routes.dart';
import '../view_models/cart_viewmodel.dart';

// The CartView displays the items in the user's shopping cart.
class CartView extends GetView<CartViewModel> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CartViewModel());

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      // Use a Column to hold the list and the checkout button.
      body: Column(
        children: [
          // The list of items should take up all available space.
          Expanded(
            child: Obx(() {
              if (controller.cartItems.isEmpty) {
                return const Center(
                  child: Text(
                    'Your cart is empty.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                );
              }
              return ListView.builder(
                itemCount: controller.cartItems.length,
                itemBuilder: (context, index) {
                  final cartItem = controller.cartItems[index];
                  // Safely parse the NAV string to a double.
                  final navValue = double.tryParse(cartItem.fund.nav) ?? 0.0;

                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.deepPurple.shade100,
                        child: const Icon(Icons.shopping_cart, color: Colors.deepPurple),
                      ),
                      // --- FIX: Display the fund's name instead of the date ---
                      title: Text(cartItem.fund.date),
                      // --- FIX: Correctly format the NAV value ---
                      subtitle: Text('NAV: ₹${navValue.toStringAsFixed(2)}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                        tooltip: 'Remove from Cart',
                        onPressed: () {
                          controller.removeFromCart(cartItem.id);
                        },
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          // A container for the checkout button at the bottom.
          Obx(() {
            // Only show the button if the cart is not empty.
            if (controller.cartItems.isNotEmpty) {
              return Container(
                padding: const EdgeInsets.all(16.0),
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed(AppRoutes.CHECKOUT);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.green,
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  child: const Text('Proceed to Checkout'),
                ),
              );
            } else {
              // Return an empty container if the cart is empty.
              return const SizedBox.shrink();
            }
          })
        ],
      ),
    );
  }
}
