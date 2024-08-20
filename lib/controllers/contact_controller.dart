import 'dart:developer';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/models/contact_model.dart';
import 'package:get/get.dart';
import '../data/data_source/remote/api_constants.dart';
import '../data/data_source/remote/dio_helper.dart';

abstract class ContactController extends GetxController {
  getContactData();
}

class ContactControllerImp extends ContactController {
  @override
  void onInit() {
    getContactData();
    super.onInit();
  }

// model variables
  ContactModel? contactModel;
  ContactResult? contactData;

//-- Get Contact Info of support company --//
  @override
  getContactData() {
    DioHelper.getData(
      url: ApiConstants.getContactPath,
      token: pToken,
    ).then((value) {
      log(value.data['message']);
      contactModel = ContactModel.fromJson(value.data);
      contactData = contactModel!.data!.result!.first;
      update();
    }).catchError((error) {
      log(error.toString());
    });
  }
}
