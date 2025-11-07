import 'package:e_shopping/main.dart';
import 'package:e_shopping/view/cart_screen.dart';
import 'package:e_shopping/view/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_shopping/controller/provider/e_shop_provider.dart';

class EShop extends StatefulWidget {
  const EShop({super.key});
  

  @override
  State<EShop> createState() => _EShopState();
  
}


class _EShopState extends State<EShop> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    
  }
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EShopProvider>();
    final products = provider.productsList;

    return Scaffold(
    
      appBar: AppBar(
        title: const Text("OceanCart"),
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> CartScreen()));
                },
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(Icons.shopping_cart, size: 32),
                ),
              ),

            
              Builder(
                builder: (context) {
                  final provider = context.watch<EShopProvider>();

                  return provider.cartCount > 0
                      ? Positioned(
                          right: 6,
                          top: 6,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              provider.cartCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink();
                },
              ),
            ],
          ),
          SizedBox(width: 5,), 
          Icon(Icons.notifications_none , size: 32,),
          SizedBox(width: 5,), 
          Icon(Icons.person , size: 32,), 
          SizedBox(width: 5,)
        ],
        
      ),

      body: products.isEmpty
          ? const Center(child: Text("No products available"))
          : Padding(
              padding: const EdgeInsets.all(10),
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7, // 2 columns (like Daraz)
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.6, // adjust height/width
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  final title = product["title"] ?? "No Title";
                  final price = product["price"]?.toString() ?? "0";
                  final imageUrl = product["thumbnail"] ?? "";

                  return InkWell(
                    onTap: () {
                      context.read<EShopProvider>().selectProductByIndex(index);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color:  Color(0x551E3A8A),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 🖼 Product Image
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: imageUrl.isNotEmpty
                                ? Image.network(
                                    imageUrl,
                                    height: 140,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Icon(
                                              Icons.broken_image,
                                              size: 60,
                                            ),
                                  )
                                : const Icon(
                                    Icons.image_not_supported,
                                    size: 60,
                                  ),
                          ),

                          // 🏷 Title & Price
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "\$$price",
                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
