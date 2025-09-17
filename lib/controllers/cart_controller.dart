import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/cart_item.dart';
import '../models/product_model.dart';

class CartController extends GetxController {
  var cartItems = <CartItem>[].obs;
  final storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  void addToCart(Product product) {
    final index = cartItems.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      cartItems[index].quantity++;
    } else {
      cartItems.add(CartItem(product: product));
    }
    saveCart();
  }

  void removeFromCart(Product product) {
    cartItems.removeWhere((item) => item.product.id == product.id);
    saveCart();
  }

  void updateQuantity(Product product, int qty) {
    final index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      if (qty <= 0) {
        cartItems.removeAt(index);
      } else {
        cartItems[index].quantity.value = qty;
      }
      saveCart();
    }
  }



  double get total =>
      cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  void saveCart() {
    final data = cartItems.map((e) => e.toJson()).toList();
    storage.write("cart", data);
  }

  void loadCart() {
    final data = storage.read<List>("cart") ?? [];
    cartItems.value =
        data.map((e) => CartItem.fromJson(Map<String, dynamic>.from(e))).toList();
  }
}
