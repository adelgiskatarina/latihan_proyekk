import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  String _formatPrice(double price) =>
      'Rp ${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.')}';

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final inCart = cart.isInCart(product.id);

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.5, end: 1.0),
                duration: const Duration(milliseconds: 400),
                curve: Curves.elasticOut,
                builder: (_, value, child) =>
                    Transform.scale(scale: value, child: child),
                child: Text(product.emoji,
                    style: const TextStyle(fontSize: 100)),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text(product.name,
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold))),
                Chip(label: Text(product.category)),
              ],
            ),
            const SizedBox(height: 8),
            Text(_formatPrice(product.price),
                style: const TextStyle(
                    fontSize: 22,
                    color: Colors.deepPurple,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            const Text('Deskripsi',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(product.description,
                style: const TextStyle(fontSize: 15, height: 1.6)),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: inCart
                  ? OutlinedButton.icon(
                      onPressed: () {
                        cart.removeItem(product.id);
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.remove_shopping_cart),
                      label: const Text('Hapus dari Keranjang',
                          style: TextStyle(fontSize: 16)),
                      style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red)),
                    )
                  : ElevatedButton.icon(
                      onPressed: () {
                        cart.addItem(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                '${product.name} ditambahkan ke keranjang!'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Tambah ke Keranjang',
                          style: TextStyle(fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(52)),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
