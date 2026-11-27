import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product, required this.onTap});
  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      minVerticalPadding: 8,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          product.imagePath,
          width: 56,
          height: 56,
          fit: BoxFit.cover,
          semanticLabel: product.name,
        ),
      ),
      title: Text(product.name),
      subtitle: Text('\'₱${product.price.toStringAsFixed(2)}'),
    );
  }
}