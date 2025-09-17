import 'product_model.dart';
import 'package:get/get.dart';

class CartItem {
  final Product product;
  var quantity = 1.obs;

  CartItem({required this.product, int quantity = 1}) {
    this.quantity.value = quantity;
  }

  double get totalPrice => product.price * quantity.value;

  Map<String, dynamic> toJson() => {
    "product": product.toJson(),
    "quantity": quantity.value,
  };

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: Product.fromJson(json['product']),
      quantity: json['quantity'],
    );
  }
}
