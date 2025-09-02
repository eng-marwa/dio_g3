import 'package:dio_g3/home.dart';
import 'package:dio_g3/provider/products_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChangeNotifierProvider<ProductsProvider>(
        create: (context) => ProductsProvider(),
        child: MyHomePage(),
      ),
    );
  }
}
