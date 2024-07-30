import 'package:dio/dio.dart';

class DioHelper {
  static late Dio dio;

  static init() {
    dio = Dio(
      BaseOptions(
        receiveDataWhenStatusError: true,
        // persistentConnection: false,
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Do something before request is sent
          print('Request ${options.method}: ${options.path}');
          print('Request body : ${options.data}');
          print('Request headers : ${options.headers}');
          return handler.next(options); // continue with the request
        },
        onResponse: (response, handler) {
          // Do something with the response data
          print('Response ${response.statusCode}: ${response.data}');
          return handler.next(response); // continue with the response
        },
        onError: (DioException e, handler) {
          // Handle request errors
          print('Error: ${e.message}');
          return handler.next(e); // continue with the error
        },
      ),
    );
  }

  //method to get data from api
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    // API body
    Map<String, dynamic>? data,
    String lang = 'en',
    String? token,
  }) async {
    dio.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': "Bearer $token",
    };
    return await dio.get(url, queryParameters: query, data: data);
  }

  //method to send data to api
  // removed await and async
  static Future<Response> postData({
    required String url,
    Map<String, dynamic>? query,
    required Map<String, dynamic>? data,
    String lang = 'en',
    String? token,
  }) async {
    dio.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': "Bearer $token",
    };

    return await dio.post(
      url,
      queryParameters: query,
      data: data,
    );
  }

  //method to update data to api
  static Future<Response> putData({
    required String url,
    Map<String, dynamic>? query,
    required Map<String, dynamic>? data,
    String lang = 'en',
    String? token,
  }) async {
    dio.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': token ?? '',
    };

    return await dio.put(
      url,
      queryParameters: query,
      data: data,
    );
  }

  //method to delete data from api
  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? query,
    required Map<String, dynamic>? data,
    String lang = 'en',
    String? token,
  }) async {
    dio.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': token,
    };

    return await dio.delete(
      url,
      queryParameters: query,
      data: data,
    );
  }
}
