import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_shopping/controller/provider/e_shop_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EShopProvider>();
    final index = provider.selectedIndex;
    final products = provider.productsList;

    if (index == null || index < 0 || index >= products.length) {
      return const Scaffold(
        body: Center(child: Text("Invalid product selected")),
      );
    }

    final product = products[index];

    return Scaffold(
    
      appBar: AppBar(title: Text(product["title"] ?? "Product Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Center(
              child: Image.network(
                product["thumbnail"] ?? "",
                height: 220,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 100),
              ),
            ),
            const SizedBox(height: 20),

            // Title
            Text(
              product["title"] ?? "",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Price
            Text(
              "\$${product["price"] ?? "0"}",
              style: const TextStyle(fontSize: 20, color: Colors.green),
            ),
            const SizedBox(height: 12),

            // Rating
            if (product["rating"] != null)
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 22),
                  const SizedBox(width: 5),
                  Text(
                    "${product["rating"]}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            const SizedBox(height: 8),

            // Stock
            if (product["stock"] != null)
              Text(
                "In Stock: ${product["stock"]}",
                style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
              ),
            const SizedBox(height: 16),

            // Description
            Text(
              product["description"] ?? "No description available.",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),

            // 🛒 ADD TO CART BUTTON
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 36,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  provider.toggleCart(product);
                },
                icon: Icon(
                  provider.isInCart(product)
                      ? Icons.check_circle
                      : Icons.add_shopping_cart,
                ),
                label: Text(
                  provider.isInCart(product) ? "Added to Cart" : "Add to cart",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
