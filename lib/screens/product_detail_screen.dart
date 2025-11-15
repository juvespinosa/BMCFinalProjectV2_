import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_app/providers/cart_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;
  final Map<String, dynamic> productData;

  const ProductDetailScreen({
    super.key,
    required this.productId,
    required this.productData,
  });

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(productData['name'])),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Price: ₱${productData['price']}'),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              cart.addItem(productId, productData['name'], productData['price']);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Added to cart!')),
              );
            },
            child: const Text('Add to Cart'),
          ),
        ],
      ),
    );
  }
}
