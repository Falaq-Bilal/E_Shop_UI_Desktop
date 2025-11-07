import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_shopping/controller/provider/e_shop_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EShopProvider>();
    final cartItems = provider.cartItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"),
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                "Your cart is empty 🛒",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: ListTile(
                    leading: Image.network(
                      item["thumbnail"] ?? "",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(item["title"] ?? "No Title"),
                    subtitle: Text("\$${item["price"] ?? 0}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () {
                        provider.removeFromCart(item);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
