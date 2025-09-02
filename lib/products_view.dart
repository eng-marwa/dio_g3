import 'package:dio_g3/model/products_response.dart';
import 'package:flutter/material.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => ListTile(
        leading: Image.network(products[index].thumbnail!),
        title: Text(products[index].title!),
        subtitle: Text(products[index].price.toString()),
      ),
      separatorBuilder: (context, index) => SizedBox(height: 16),
      itemCount: products.length,
    );
  }
}
