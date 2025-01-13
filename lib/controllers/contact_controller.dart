import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/models/contact_model.dart';
import 'package:get/get.dart';
import '../data/data_source/remote/api_constants.dart';
import '../data/data_source/remote/dio_helper.dart';
import '../data/data_source/static/values/values.dart';

abstract class ContactController extends GetxController {
  getContactData();
}

class ContactControllerImp extends ContactController {
  late LocaleController localeController;

  @override
  void onInit() {
    localeController = Get.find<LocaleController>();
    super.onInit();
  }
  @override
  void onReady() {
    getContactData();
    super.onReady();
  }

// model variables
  ContactModel? contactModel;
  ContactData? contactData;

//-- Get Contact Info of support company --//
  @override
  getContactData() {
    DioHelper.getData(
            url: ApiConstants.getContactPath,
            token: pToken,
            lang: (localeController.languageValue == 'English') ? 'en' : 'ar')
        .then((value) {
      //log(value.data['message']);
      contactModel = ContactModel.fromJson(value.data);
      contactData = contactModel!.data;
      update();
    }).catchError((error) {
      //log(error.toString());
    });
  }
}
