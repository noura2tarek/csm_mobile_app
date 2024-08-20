import 'dart:developer';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/models/terms&p_model.dart';
import 'package:get/get.dart';
import '../data/data_source/remote/api_constants.dart';
import '../data/data_source/remote/dio_helper.dart';

abstract class PrivacyPolicyController extends GetxController {
  getPrivacyData();
}

class PrivacyPolicyControllerImp extends PrivacyPolicyController {
  @override
  void onInit() {
    getPrivacyData();
    super.onInit();
  }

// model variables
  TermsAndPLModel? privacyModel;
  Result? privacyData;

//-- Get Privacy policy of support company --//
  @override
  getPrivacyData() {
    DioHelper.getData(
      url: ApiConstants.getPoliciesPath,
      token: pToken,
    ).then((value) {
      log(value.data['message']);
      privacyModel = TermsAndPLModel.fromJson(value.data);
      privacyData = privacyModel!.data!.result!.first;
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }
}
