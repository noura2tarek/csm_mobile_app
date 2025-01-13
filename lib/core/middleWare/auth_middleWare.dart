import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/data_source/local/cache_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings_en.dart';

class AuthMiddleWare extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    String? token = CacheHelper.getData(key: AppStringsEn.tokenKey) as String?;
    if (token != null) {
      pToken = token;
      //print('pToken is $pToken');
      return const RouteSettings(name: AppRoutes.homeLayoutRoute);
    } else {
      //print('pToken is empty');
      return null;
    }
  }
}
