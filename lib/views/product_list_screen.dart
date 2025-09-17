import 'package:e_commerce_mini_app/views/product_detail_screen.dart';
import 'package:e_commerce_mini_app/views/widget/product_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import 'cart_screen.dart';


class ProductListScreen extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());

  ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Get.to(() => CartScreen()),
          ),
        ],
      ),

      body: Obx(() {
        if (controller.products.isEmpty && controller.isLoading.value) {
          return const ProductShimmer();
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (scrollInfo) {
            if (scrollInfo.metrics.pixels ==
                scrollInfo.metrics.maxScrollExtent &&
                !controller.isLoading.value) {
              controller.fetchProducts();
            }
            return true;
          },
          child: GridView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: controller.products.length +
                (controller.hasMore.value ? 1 : 0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (context, index) {
              if (index < controller.products.length) {
                final product = controller.products[index];
                return InkWell(
                  onTap: () {
                    Get.to(() => ProductDetailScreen(product: product));
                  },
                  child: Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Image.network(
                            product.thumbnail,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            product.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          child: Text(
                            "\$${product.price}",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, color: Colors.green),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),
        );
      }),
    );
  }
}
