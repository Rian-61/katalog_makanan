import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: cart.items.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart_outlined,
                            size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Keranjang masih kosong',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: const Icon(Icons.fastfood),
                      title: Text(cart.items[index].name),
                      subtitle: Text(
                        'Rp ${cart.items[index].price.toStringAsFixed(0)}',
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  ),
          ),

          const Divider(),

          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: cart.items.isEmpty ? null : () => cart.removeAll(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                disabledBackgroundColor: Colors.grey.shade300,
              ),
              child: const Text('Hapus Keranjang'),
            ),
          ),
        ],
      ),
    );
  }
}