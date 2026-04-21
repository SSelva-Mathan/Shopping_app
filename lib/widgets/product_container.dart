import 'package:flutter/material.dart';

class ProductList extends StatelessWidget {
  final Map<String, dynamic> product;
  final Color backgroundcolor;
  const ProductList({
    super.key,
    required this.product,
    required this.backgroundcolor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: backgroundcolor,
        // border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product['title'],
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 5),
          Text(
            '\$${product['price']}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 5),
          Center(child: Image.asset(product['imageUrl'], height: 175)),
        ],
      ),
    );
  }
}
