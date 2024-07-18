import 'package:csm_app/data/data_source/local/cache_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../services/services.dart';
import '../utils/app_routes.dart';
import '../values/values.dart';

class AuthMiddleWare extends GetMiddleware {

  MyServices services = Get.find();
  
  @override
  int? get priority => 1;
  //{id: cfe0576a-f97a-418c-a209-99c14b61d67b, email: ahmed@aitbeg.com, userType: agent, firstName: Ahmed, LastName: Ali, supportUser: 1, image: null, iat: 1720534070, exp: 1728310070}
  @override
  RouteSettings? redirect(String? route) {
    String? token = CacheHelper.getData(key: "token") as String?;
    if (token != null) {
      print("token is $token");
      Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
      if(decodedToken["userType"] == "customer") {
        print(" user is  customer");
        if(decodedToken["isManager"] ==  1){
           isManager = true;
           print("isManager is $isManager");
         } else{
           isManager = true;  // change it to false
           print("isManager is $isManager");
         }
        return const RouteSettings (name: AppRoutes.homeLayoutRoute);
      } else {
        print("not customer");
        return const RouteSettings(name: AppRoutes.notAuthorizedRoute);
      }
    } else {
      print("token is null");
      return null;
    }
  }
}
