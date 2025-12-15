import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/product_dummyjson.dart';
import 'package:flutter_application_1/widgets/base_scaffold.dart';

// ==============================================
// PRODUCT DETAIL PAGE
// ==============================================
class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      title: product.title,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(
              product.thumbnail.isNotEmpty
                  ? product.thumbnail
                  : (product.images.isNotEmpty ? product.images.first : ""),
              height: 250,
              errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, size: 80),
            ),

            const SizedBox(height: 20),

            Text(
              product.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              "\$${product.price}",
              style: const TextStyle(
                color: Colors.red,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 18),
                const SizedBox(width: 4),
                Text(
                  product.rating.toStringAsFixed(1),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text(product.description, style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
              ),
              child: const Text("Đặt hàng ngay"),
            ),
          ],
        ),
      ),
    );
  }
}

