import 'dart:developer';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/models/terms&p_model.dart';
import 'package:get/get.dart';
import '../data/data_source/remote/api_constants.dart';
import '../data/data_source/remote/dio_helper.dart';

abstract class TermsAndConditionsController extends GetxController {
  getTermsCond();
}

class TermsAndConditionsControllerImp extends TermsAndConditionsController {
  @override
  void onInit() {
    getTermsCond();
    super.onInit();
  }

// model variables
  TermsAndPLModel? termsModel;
  Result? termsData;

//-- Get terms and conditions of support company --//
  @override
  getTermsCond() {
    DioHelper.getData(
      url: ApiConstants.getTermsPath,
      token: pToken,
    ).then((value) {
      log(value.data['message']);
      termsModel = TermsAndPLModel.fromJson(value.data);
      termsData = termsModel!.data!.result!.first;
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }
}
