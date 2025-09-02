import 'package:json_annotation/json_annotation.dart';
part 'products_response.g.dart';

@JsonSerializable()
class ProductsResponse {
  List<Product>? products = [];

  ProductsResponse({this.products});

  factory ProductsResponse.fromJson(Map<String,dynamic> json)=>_$ProductsResponseFromJson(json);


}

@JsonSerializable()
class Product {
  final int? id;
  final String? title;
  final double price;
  final String? thumbnail;

  Product({this.id, this.title, this.price = 0.0, this.thumbnail});

  factory Product.fromJson(Map<String,dynamic> json)=>_$ProductFromJson(json);


}
