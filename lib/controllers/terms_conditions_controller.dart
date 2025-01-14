import 'package:csm_app/data/models/terms&p_model.dart';
import 'package:get/get.dart';
import '../data/data_source/remote/api_constants.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/data_source/static/values/values.dart';

abstract class TermsAndConditionsController extends GetxController {
  getTermsCond();
}

class TermsAndConditionsControllerImp extends TermsAndConditionsController {
  @override
  void onReady() {
    getTermsCond();
    super.onReady();
  }

// model variables
  TermsAndPLModel? termsModel;
  Data? termsData;
  bool isLoading = false;

//-- Get terms and conditions of support company --//
  @override
  getTermsCond() {
    isLoading = true;
    update();
    DioHelper.getData(
      url: ApiConstants.getTermsPath,
      token: pToken,
    ).then((value) {
      isLoading = false;
      termsModel = TermsAndPLModel.fromJson(value.data);
      termsData = termsModel!.data;
      update();
    }).catchError((error) {
      isLoading = false;
      update();
    });
  }
}
