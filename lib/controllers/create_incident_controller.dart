import 'dart:developer';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../core/functions/functions.dart';
import '../core/utils/app_colors.dart';
import '../core/utils/app_styles.dart';
import '../data/data_source/remote/dio_helper.dart';

abstract class CreateIncidentController extends GetxController {
  // on changed drop down
  onChanged({required String? value});
  //pick file
  addAttachment();
  // remove file
  removeFileAttachment({required int index});
  // add incident method
  addIncident({
    required String description,
  });
}

class CreateIncidentControllerImp extends CreateIncidentController {
  String sDigitalCategoryId = '';
  String sDigitalCategoryName = '';
  String sDigitalSubCategoryId = '';
  String sDigitalSubCategoryName = '';
  String sDigitalItemId = '';
  String sDigitalItemName = '';
  String urgencyValue = '37'.tr;
  late TextEditingController descriptionController;

  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalCategoryName = Get.arguments['sDigitalCategoryName'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalSubCategoryName = Get.arguments['sDigitalSubCategoryName'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    sDigitalItemName = Get.arguments['sDigitalItemName'];
    descriptionController = TextEditingController();
    super.onInit();
  }

  @override
  addIncident({required String description}) {
    DioHelper.postData(
      url: ApiConstants.addIncidentPath,
      data: {
        "description": description,
        "urgency": urgencyValue,
        "categoryName": sDigitalCategoryName,
        "subcategoryId": sDigitalSubCategoryId,
        "issueId": sDigitalItemId,
        "attachment": pickedFiles[0].path,
      },
      // token from global variables
      token: pToken,
    ).then((value) {
      print(value.data);
      print("incident created successfully");
      Get.snackbar(
        "Success",
        "${value.data['message']}",
        colorText: AppColors.black2,
        backgroundColor: chooseToastColor(ToastStates.SUCCESS),
        snackPosition: SnackPosition.BOTTOM,
        titleText: Text(
          "Success",
          style: AppStyles.boldStyle.copyWith(color: AppColors.black2),
        ),
        messageText: Text(
          "${value.data['message']}",
          style: AppStyles.MediumStyle18.copyWith(
              fontSize: 15.0, color: AppColors.black2),
        ),
      );
      // categoryModel = DigitalCategoryModel.fromJson(value.data);
      // print(categoryModel);

      // if success
      // show  Snack Bar submitted successfully
      // then nav back to home
      update();
      Get.toNamed(AppRoutes.homeLayoutRoute);
    }).catchError((error) {
      log(error.toString());
    });
  }

  // on changed urgency  drop down
  @override
  onChanged({required String? value}) {
    if (value != null) {
      urgencyValue = value;
    }
    update();
  }

  final List<PlatformFile> pickedFiles = [];
  final List<String> filesSizes = [];

  //final List<File> files =[];

  @override
  addAttachment() async {
    await pickFile().then((file) async {
      if (file != null) {
        print(file.name);
        // MB =bytes / 1000000
        String formattedSize = getFileSizeString(bytes: file.size);
        print(formattedSize);
        print(file.extension);
        print(file.path);
        pickedFiles.add(file);
        filesSizes.add(formattedSize);
        // files.add(File(file.path!));
        // print(files[0]);
      }
    });
    update();
  }

  @override
  removeFileAttachment({required int index}) {
    removeFile(pickedFiles: pickedFiles, index: index);
    update();
  }

  // dispose
  @override
  void dispose() {
    descriptionController.dispose();
    super.dispose();
  }
}
