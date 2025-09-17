import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: "https://dummyjson.com/"));

  Future<List<Product>> fetchProducts({int limit = 10, int skip = 0}) async {
    try {
      final response = await _dio.get("products", queryParameters: {
        "limit": limit,
        "skip": skip,
      });

      final List data = response.data['products'];
      return data.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      throw Exception("Failed to fetch products: $e");
    }
  }
}
