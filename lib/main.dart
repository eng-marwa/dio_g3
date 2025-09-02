import 'package:dio_g3/my_app.dart';
import 'package:dio_g3/network/api_service.dart';
import 'package:flutter/material.dart';

void main() {
  ApiService.instance.fetchProducts();
  runApp(const MyApp());
}
