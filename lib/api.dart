import 'package:dio/dio.dart';
import 'package:flutter_application_1/models/product_dummyjson.dart';

class API {
  final Dio _dio = Dio();
  static const String baseUrl = "https://dummyjson.com/products";

  // Lấy tất cả sản phẩm
  Future<List<Product>> getAlLProduct() async {
    try {
      var response = await _dio.get(baseUrl);
      List<Product> lsProduct = [];
      if (response.statusCode == 200) {
        List ls = response.data["products"] ?? [];
        lsProduct = ls.map((json) => Product.fromJson(json)).toList();
      }
      return lsProduct;
    } catch (e) {
      throw Exception("Error loading products: $e");
    }
  }

  // Tìm kiếm sản phẩm
  Future<List<Product>> searchProducts(String query) async {
    try {
      var response = await _dio.get("$baseUrl/search", queryParameters: {
        "q": query,
      });
      List<Product> lsProduct = [];
      if (response.statusCode == 200) {
        List ls = response.data["products"] ?? [];
        lsProduct = ls.map((json) => Product.fromJson(json)).toList();
      }
      return lsProduct;
    } catch (e) {
      throw Exception("Error searching products: $e");
    }
  }

  // Lấy sản phẩm theo category
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      var response = await _dio.get("$baseUrl/category/$category");
      List<Product> lsProduct = [];
      if (response.statusCode == 200) {
        List ls = response.data["products"] ?? [];
        lsProduct = ls.map((json) => Product.fromJson(json)).toList();
      }
      return lsProduct;
    } catch (e) {
      throw Exception("Error loading products by category: $e");
    }
  }

  // Lấy danh sách categories
  Future<List<String>> getCategories() async {
    try {
      var response = await _dio.get("$baseUrl/categories");
      if (response.statusCode == 200) {
        List<dynamic> categories = response.data ?? [];
        return categories.map((e) => e.toString()).toList();
      }
      return [];
    } catch (e) {
      throw Exception("Error loading categories: $e");
    }
  }
}

var testapi = API();
