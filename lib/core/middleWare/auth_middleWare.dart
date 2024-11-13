import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/data_source/local/cache_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../services/services.dart';
import '../utils/app_routes.dart';

class AuthMiddleWare extends GetMiddleware {
  MyServices services = Get.find();

  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    String? token = CacheHelper.getData(key: 'token') as String?;
    //print('token is $token');
    if (token != null) {
      pToken = token;
      return const RouteSettings(name: AppRoutes.homeLayoutRoute);
    } else {
      return null;
    }
  }
}
