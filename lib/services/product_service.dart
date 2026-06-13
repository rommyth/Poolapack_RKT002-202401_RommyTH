import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../models/product.dart';

class ProductService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.poolapack.id/api',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'x-poolapack-secretkey': 'docqxey9p2j4shs1ms57szlv2knyuebja2b36chm',
        'Content-Type': 'application/json',
      },
    ),
  );

  Future<Either<String, ProductPost>> fetchProductDetail(
    String productId,
  ) async {
    try {
      final response = await _dio.get('/produk-post/show-all/$productId');
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = response.data;
        if (jsonResponse['status'] == true) {
          final result = ProductPost.fromJson(jsonResponse['data']);
          return right(result);
        } else {
          return left(jsonResponse['message'] ?? 'Failed to get product data');
        }
      } else {
        return left('Server returned status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      String errorMessage = 'Failed to fetch product details';
      if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = 'Connection timed out';
      } else if (e.type == DioExceptionType.receiveTimeout) {
        errorMessage = 'Response timed out';
      } else if (e.response != null) {
        errorMessage =
            e.response?.data['message'] ??
            e.response?.statusMessage ??
            'Unknown error';
      } else if (e.message != null) {
        errorMessage = e.message!;
      }
      return left(errorMessage);
    } catch (e) {
      return left(e.toString());
    }
  }
}
