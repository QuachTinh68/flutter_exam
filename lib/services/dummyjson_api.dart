import 'package:dio/dio.dart';
import 'package:flutter_application_1/models/product_dummyjson.dart';

Future<List<Product>> getAllProducts() async {
  final dio = Dio();

  try {
    final response = await dio.get("https://dummyjson.com/products");

    if (response.statusCode == 200) {
      // API trả về dạng:
      // {
      //   "products": [ ... ],
      //   "limit": 30,
      //   "skip": 0,
      //   "total": 100
      // }
      List<dynamic> productsJson = response.data["products"];

      return productsJson.map((e) => Product.fromJson(e)).toList();
    } else {
      print("Error: ${response.statusCode}");
      return [];
    }
  } catch (e) {
    print("Exception: $e");
    return [];
  }
}

