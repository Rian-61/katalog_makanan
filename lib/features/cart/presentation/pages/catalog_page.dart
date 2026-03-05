import 'package:flutter/material.dart';
import '../../domain/entities/product.dart';
import '../widgets/add_button_widget.dart';
import '../../../../core/routes/app_router.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  static final List<Product> _products = [
    const Product(id: '1', name: 'Nasi Goreng', price: 15000),
    const Product(id: '2', name: 'Sate Ayam', price: 20000),
    const Product(id: '3', name: 'Es Teh', price: 5000),
    const Product(id: '4', name: 'Ayam Bakar', price: 25000),
    const Product(id: '5', name: 'Kopi', price: 8000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Makanan'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, AppRouter.cart),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) => ListTile(
          title: Text(_products[index].name),
          subtitle: Text(
            'Rp ${_products[index].price.toStringAsFixed(0)}',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          trailing: AddButtonWidget(product: _products[index]),
        ),
      ),
    );
  }
}