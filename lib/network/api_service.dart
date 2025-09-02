import 'package:dio/dio.dart';
import 'package:dio_g3/model/products_response.dart';
import 'package:dio_g3/network/api_constants.dart';
import 'package:dio_g3/network/api_exception.dart';
import 'package:dio_g3/network/api_result.dart';
import 'package:dio_g3/network/dio_config.dart';

class ApiService {
  ApiService._();

  static final ApiService instance = ApiService._();

  Future<ApiResult<ProductsResponse>> fetchProducts() async {
    var dio = DioConfig.getDio();
    try {
      Response response = await dio.get(
        ApiConstants.productsEndPoint,
        queryParameters: {'select': 'title,price,thumbnail'},
      );
      if (response.statusCode == 200) {
        return ApiResult.success(ProductsResponse.fromJson(response.data));
      } else {
        return ApiResult.failure(
          ApiException(
            message: response.statusMessage ?? 'Failed to fetch products',
            code: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      print('Error fetching products: ${e.message}');
      return ApiResult.failure(fromDioError(e));
    }
  }
}

/*
dartz -> Either<L, R> (Left, Right)  -> functional programming (FP) approach to handle errors and results
Future<Either<ApiException,ProductsResponse>> fetchProducts() async {
  var dio = DioConfig.getDio();
  try {
    Response response = await dio.get(
      ApiConstants.productsEndPoint,
      queryParameters: {'select': 'title,price,thumbnail'},
    );
    if (response.statusCode == 200) {
      return Right(ProductsResponse.fromJson(response.data));
    } else {
      return Left(ApiException(message: response.statusMessage ?? 'Failed to fetch products', code: response.statusCode));
    }
  } on DioException catch (e) {
    print('Error fetching products: ${e.message}');
    return Left(fromDioError(e));
  }
 */
/*
freezed -> abstract class or sealed class
Future<ApiResult<ProductsResponse>> fetchProducts() async {
  var dio = DioConfig.getDio();
  try {
    Response response = await dio.get(
      ApiConstants.productsEndPoint,
      queryParameters: {'select': 'title,price,thumbnail'},
    );
    if (response.statusCode == 200) {
      return ApiResult.success(ProductsResponse.fromJson(response.data));
    } else {
      return ApiResult.failure(ApiException(message: response.statusMessage ?? 'Failed to fetch products', code: response.statusCode));
    }
  } on DioException catch (e) {
    print('Error fetching products: ${e.message}');
    return ApiResult.failure(fromDioError(e));
  }
 */
