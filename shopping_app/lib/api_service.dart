import 'package:dio/dio.dart';
import 'models/product_model.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://fakestoreapi.com',
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
    ),
  );

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await _dio.get('/products');
      if (response.statusCode == 200) {
        print('Successfully retrieved data!');
      } else {
        print("${response.statusCode} occurred!");
      }
      try {
        final rawList = response.data as List;
        print(rawList);
        final list = rawList.map((e) => Product.fromJson(e)).toList();
        print(list);
        return list;
      } catch (e) {
        print("$e occured ");
        rethrow;
      }
    } on DioException catch (e) {
      throw Exception('Failed to fetch posts: ${e.message}');
    }
  }
}
