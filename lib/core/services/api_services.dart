import 'dart:developer' as developer;
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService({required Dio dio}) : _dio = dio;

  // ----------GET Request----------
  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
    Object? data,
  }) async {
    printUrl(endpoint);

    final response = await _dio.get(
      endpoint,
      queryParameters: queryParams,
      data: data,
    );
    printResponse(response);
    return response;
  }

  // ----------POST Request----------
  Future<Response> post(String endpoint, {required Object? data}) async {
    printUrl(endpoint);
    final response = await _dio.post(endpoint, data: data);
    printResponse(response);
    return response;
  }

  // ----------Delete Request----------
  Future<Response> delete(String endpoint, {required Object? data}) async {
    printUrl(endpoint);
    final response = await _dio.delete(endpoint, data: data);
    printResponse(response);
    return response;
  }

  // ----------PUT Request----------
  Future<Response> put(String endpoint, {required Object? data}) async {
    printUrl(endpoint);
    final response = await _dio.put(endpoint, data: data);
    printResponse(response);
    return response;
  }

  void printUrl(String endpoint) {
    developer.log('${_dio.options.baseUrl}$endpoint', name: 'network.request');
  }

  void printResponse(Response<dynamic> response) {
    developer.log(
      'response =>${response.statusCode}\n${response.data}',
      name: 'network.response',
    );
  }
}
