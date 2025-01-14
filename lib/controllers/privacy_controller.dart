import 'package:csm_app/data/models/terms&p_model.dart';
import 'package:get/get.dart';
import '../data/data_source/remote/api_constants.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/data_source/static/values/values.dart';

abstract class PrivacyPolicyController extends GetxController {
  getPrivacyData();
}

class PrivacyPolicyControllerImp extends PrivacyPolicyController {
  @override
  void onReady() {
    getPrivacyData();
    super.onReady();
  }

// model variables
  TermsAndPLModel? privacyModel;
  Data? privacyData;
  bool isLoading = false;

//-- Get Privacy policy of support company --//
  @override
  getPrivacyData() {
    isLoading = true;
    update();
    DioHelper.getData(
      url: ApiConstants.getPoliciesPath,
      token: pToken,
    ).then((value) {
      isLoading = false;
      privacyModel = TermsAndPLModel.fromJson(value.data);
      privacyData = privacyModel!.data;
      update();
    }).catchError((_) {
      isLoading = false;
      update();
    });
  }
}
