import 'package:dio_g3/model/products_response.dart';
import 'package:dio_g3/network/api_result.dart';
import 'package:dio_g3/network/api_service.dart';
import 'package:flutter/material.dart';

class ProductsProvider extends ChangeNotifier {
  ProductsResponse? response;
  String? error;

  Future<void> handleProductsResult() async {
    ApiResult result = await ApiService.instance.fetchProducts();
    result.when(
      success: (data) {
        response = data!;
        error = null;
        notifyListeners();
      },
      failure: (e) {
        error = '${e.message} ${e.code}';
        response = null;
        notifyListeners();
      },
    );
  }
}
