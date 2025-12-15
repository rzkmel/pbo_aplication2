// Placeholder for product_card.dart

// Kartu produk sederhana (reusable)
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String type;
  final int stock;
  final double price;
  final VoidCallback? onTap;

  const ProductCard({
    required this.name,
    required this.type,
    required this.stock,
    required this.price,
    this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(name),
        subtitle: Text('$type • Stock: $stock'),
        trailing: Text(price.toString()),
      ),
    );
  }
}
