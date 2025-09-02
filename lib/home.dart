import 'package:dio_g3/model/products_response.dart';
import 'package:dio_g3/network/api_result.dart';
import 'package:dio_g3/network/api_service.dart';
import 'package:dio_g3/products_view.dart';
import 'package:dio_g3/provider/products_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<ProductsProvider>(
          builder: (context, provider, child) {
            if (provider.response != null) {
              return ProductsView(products: provider.response!.products!);
            } else if (provider.error != null) {
              return Center(
                child: Text(
                  provider.error!,
                  style: TextStyle(color: Colors.red),
                ),
              );
            } else {
              provider.handleProductsResult();
              return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
