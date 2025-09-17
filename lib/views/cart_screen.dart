import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class CartScreen extends StatelessWidget {
  final CartController controller = Get.put(CartController());
  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shopping Cart")),
      body: Obx(() {
        if (controller.cartItems.isEmpty) {
          return const Center(child: Text("Cart is empty"));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: controller.cartItems.length,
                itemBuilder: (context, index) {
                  final item = controller.cartItems[index];
                  return ListTile(
                    leading: Image.network(
                      item.product.thumbnail,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(item.product.title),
                    subtitle: Obx(() => Text(
                      "\$${item.product.price} x ${item.quantity.value} = \$${item.totalPrice.toStringAsFixed(2)}",
                    )),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () => controller.updateQuantity(
                              item.product, item.quantity.value - 1),
                        ),
                        Obx(() => Text("${item.quantity.value}")),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () => controller.updateQuantity(
                              item.product, item.quantity.value + 1),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() => Text(
                    "Total: \$${controller.total.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  )),
                  ElevatedButton(
                    onPressed: () {
                      Get.snackbar("Checkout", "Proceed to checkout...");
                    },
                    child: const Text("Checkout"),
                  ),
                ],
              ),
            )
          ],
        );
      }),
    );
  }
}
