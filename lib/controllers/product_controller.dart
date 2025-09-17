import 'package:get/get.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductController extends GetxController {
  final ApiService _apiService = ApiService();

  var products = <Product>[].obs;
  var isLoading = false.obs;
  var page = 0;
  final int limit = 10;
  var hasMore = true.obs;

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  Future<void> fetchProducts() async {
    if (isLoading.value || !hasMore.value) return;

    isLoading.value = true;
    try {
      final newProducts =
      await _apiService.fetchProducts(limit: limit, skip: page * limit);

      if (newProducts.isNotEmpty) {
        products.addAll(newProducts);
        page++;
      } else {
        hasMore.value = false;
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
