import 'package:dio/dio.dart';
import 'package:flutter_provider/apiexception.dart';
import 'package:flutter_provider/apiresponse.dart';

abstract class Baseapiservice {
  final Dio _dio;
  Baseapiservice(this._dio);

  Future<ApiResposne<T>> get<T>(
    String path, {
    Map<String, dynamic>? query,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: query);
      return _handleResponse<T>(response, fromJson);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  ApiResposne<T> _handleResponse<T>(
    Response response,
    T Function(Map<String, dynamic>)? fromJson,
  ) {
    if (response.statusCode == 200) {
      final data = response.data;

      if (fromJson != null) {
        return ApiResposne.success(data: fromJson(data));
      } else {
        return ApiResposne.success(data: data as T);
      }
    } else {
      throw ApiException(
        code: response.statusCode,
        message: response.statusMessage ?? 'Unkonwn error',
      );
    }
  }
}
