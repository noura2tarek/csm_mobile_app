import 'dart:developer';
import 'package:csm_app/core/utils/app_colors.dart';
import 'package:csm_app/core/utils/app_styles.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as getOb;
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import '../../../core/functions/functions.dart';

class DioHelper {
  static late Dio _dio;

  static init() {
    _dio = Dio(
      BaseOptions(
        receiveDataWhenStatusError: true,
        // persistentConnection: false,
      ),
    );
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Do something before request is sent
          log('Request ${options.method}: ${options.path}');
          log('Request body : ${options.data}');
          log('Request headers : ${options.headers}');
          return handler.next(options); // continue with the request
        },
        onResponse: (response, handler) {
          // Do something with the response data
          log('Response ${response.statusCode}: ${response.data}');
          return handler.next(response); // continue with the response
        },
        onError: (DioException e, ErrorInterceptorHandler handler) {
          // Handle request errors
          if (e.type == DioExceptionType.badResponse) {
            switch (e.response!.statusCode) {
              case 400:
                log('error: 400 - Bad Request.');
                getOb.Get.snackbar(
                  "",
                  e.response?.data['message'],
                  colorText: AppColors.black,
                  backgroundColor: chooseToastColor(ToastStates.ERROR),
                  snackPosition: SnackPosition.BOTTOM,
                  titleText: Container(),
                  messageText: Text(
                    e.response?.data['message'],
                    style: AppStyles.mediumStyle18
                        .copyWith(fontSize: 15.0, color: AppColors.black),
                  ),
                );
                break;
              case 401:
                log('error: 401 - Unauthorized.');
                getOb.Get.snackbar(
                  "",
                  e.response?.data['message'],
                  colorText: AppColors.black,
                  backgroundColor: chooseToastColor(ToastStates.ERROR),
                  snackPosition: SnackPosition.BOTTOM,
                  titleText: Container(),
                  messageText: Text(
                    e.response?.data['message'],
                    style: AppStyles.mediumStyle18
                        .copyWith(fontSize: 15.0, color: AppColors.black),
                  ),
                );
                break;
              case 404:
                log('error: 404 - Not found');
                getOb.Get.snackbar(
                  "",
                  e.response?.data['message'],
                  colorText: AppColors.black,
                  backgroundColor: chooseToastColor(ToastStates.ERROR),
                  snackPosition: SnackPosition.BOTTOM,
                  titleText: Container(),
                  messageText: Text(
                    e.response?.data['message'],
                    style: AppStyles.mediumStyle18
                        .copyWith(fontSize: 15.0, color: AppColors.black),
                  ),
                );
                break;
              case 409:
                log('error: 409 - Conflict with other request.');
                getOb.Get.snackbar(
                  "",
                  e.response?.data['message'],
                  colorText: AppColors.black2,
                  backgroundColor: chooseToastColor(ToastStates.WARNING),
                  snackPosition: SnackPosition.BOTTOM,
                  titleText: Container(),
                  messageText: Text(
                    e.response?.data['message'],
                    style: AppStyles.mediumStyle18
                        .copyWith(fontSize: 15.0, color: AppColors.black2),
                  ),
                );
                break;
              case 500:
                log('error: 500 - Internal Server Error.');
                // delete this toast later
                showToast(
                    message: e.response?.data['message'],
                    state: ToastStates.NOTIFY);
                break;
              case 501:
                log('error: 501 - Not Implemented Server Error.');
                break;
              case 502:
                log('error: 502 - Bad Gateway Server Error.');
                break;
              default:
                log('error: ${e.response!.statusCode} - ${e.response?.data['message']}');
                break;
            }
          } else if (e.type == DioExceptionType.connectionError) {
            log('error: Please check your internet connection.');
            getOb.Get.snackbar(
              "Error",
              'Please check your internet connection.',
              duration: const Duration(milliseconds: 70),
              colorText: AppColors.black2,
              backgroundColor: chooseToastColor(ToastStates.WARNING),
              snackPosition: SnackPosition.BOTTOM,
              titleText: Text(
                "Error",
                style: AppStyles.boldStyle.copyWith(color: AppColors.black2),
              ),
              messageText: Text(
                'Please check your internet connection.',
                style: AppStyles.mediumStyle18
                    .copyWith(fontSize: 15.0, color: AppColors.black2),
              ),
            );
          }
          //log('Error occurred with Data: ${e.response?.data}');
          return handler.next(e); // continue with the error
        },
      ),
    );
  }

  // Method to get data from api
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    // API body
    Map<String, dynamic>? data,
    String lang = 'en',
    String? token,
  }) async {
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept-Language': lang,
      'Authorization': "Bearer $token",
    };
    return await _dio.get(url, queryParameters: query, data: data);
  }

  // Method to download data from api //
  static Future<Response> downloadFile({
    required String url,
    required String savePath,
    void Function(int, int)? onReceiveProgress,
    CancelToken? cancelToken,
    // API body
    Map<String, dynamic>? data,
    String lang = 'en',
    String? token,
  }) async {
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept-Language': lang,
      'Authorization': "Bearer $token",
    };
    return await _dio.download(url, savePath,
        data: data,
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
        ));
  }

  //method to get stream data from api
  // static Future<Response> getStreamData({
  //   required String url,
  //   Map<String, dynamic>? query,
  //   // API body
  //   Map<String, dynamic>? data,
  //   String lang = 'en',
  //   String? token,
  // }) async {
  //   _dio.options.headers = {
  //     // 'Content-Type': 'application/json',
  //     'Accept-Language': lang,
  //     'Authorization': "Bearer $token",
  //   };
  //   return await _dio.get(url,
  //       queryParameters: query,
  //       data: data,
  //       options: Options(
  //         responseType: ResponseType.stream,
  //       ));
  // }

  //method to send data to api
  static Future<Response> postData({
    required String url,
    Map<String, dynamic>? query,
    required Map<String, dynamic> data,
    String lang = 'en',
    String? token,
  }) async {
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept-Language': lang,
      'Authorization': "Bearer $token",
    };
    return await _dio.post(
      url,
      queryParameters: query,
      data: data,
    );
  }

  //method to send data to api
  static Future<Response> postFormData({
    required String url,
    Map<String, dynamic>? query,
    required dynamic data,
    String lang = 'en',
    String? token,
  }) async {
    _dio.options.headers = {
      'Content-Type': 'multipart/form-data',
      'Accept-Language': lang,
      'Authorization': "Bearer $token",
    };
    return await _dio.post(
      url,
      queryParameters: query,
      data: data,
      onSendProgress: (int sent, int total) {
        log('$sent bytes of $total bytes sent');
      },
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
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept-Language': lang,
      'Authorization': "Bearer $token",
    };

    return await _dio.put(
      url,
      queryParameters: query,
      data: data,
    );
  }

  //method to update data to api
  static Future<Response> patchData({
    required String url,
    Map<String, dynamic>? query,
    Object? data,
    String lang = 'en',
    String? token,
  }) async {
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept-Language': lang,
      'Authorization': "Bearer $token",
    };

    return await _dio.patch(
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
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept-Language': lang,
      'Authorization': "Bearer $token",
    };

    return await _dio.delete(
      url,
      queryParameters: query,
      data: data,
    );
  }
}
