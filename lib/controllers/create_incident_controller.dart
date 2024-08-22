import 'dart:developer';
import 'dart:io';
//import 'dart:html';
//import 'dart:typed_data';
import 'package:csm_app/controllers/open_tickets/open_tickets_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/core/utils/app_strings_en.dart';
import 'package:csm_app/core/values/values.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:dio/dio.dart' as diop;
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
  addIncident({required String description});

  postIncident({required diop.FormData formData});
}

class CreateIncidentControllerImp extends CreateIncidentController {
 // late IssueControllerImp issueController;
  String sDigitalCategoryId = '';
  String sDigitalCategoryName = '';
  String sDigitalSubCategoryId = '';
  String sDigitalSubCategoryName = '';
  String sDigitalItemId = '';
  String sDigitalItemName = '';
  String urgencyValue = AppStringsEn.low;
  late TextEditingController descriptionController;
  late OpenTicketsControllerImp openTicketsController;
  late bool attachEnabled;
  late LocaleController localeController;

  // picked file variables
  late RxList<PlatformFile> pickedFiles;
  late RxList<String> filesSizes;
  late List<File> filesA;

  @override
  void onInit() {
    sDigitalCategoryId = Get.arguments['sDigitalCategoryId'];
    sDigitalCategoryName = Get.arguments['sDigitalCategoryName'];
    sDigitalSubCategoryId = Get.arguments['sDigitalSubCategoryId'];
    sDigitalSubCategoryName = Get.arguments['sDigitalSubCategoryName'];
    sDigitalItemId = Get.arguments['sDigitalItemId'];
    sDigitalItemName = Get.arguments['sDigitalItemName'];
    print('sDigitalCategoryId is $sDigitalCategoryId');
    print('sDigitalCategoryName is $sDigitalCategoryName');
    print('sDigitalSubCategoryId is $sDigitalSubCategoryId');
    print('sDigitalSubCategoryName is $sDigitalSubCategoryName');
    print('sDigitalItemId is $sDigitalItemId');
    print('sDigitalItemName is $sDigitalItemName');
    descriptionController = TextEditingController();
    openTicketsController = Get.find();
    localeController = Get.find();
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
    attachEnabled = true;
    super.onInit();
  }


  // category id : digital cat two : 61f985fa-f433-4f9a-9c7e-a11cf44467db
  // category Name: Digital Category Two
  // sub category id: ccf19a21-1343-4306-b94c-6cedab529710
  // sub category Name: Sub Category Two
  // item id :679b60ab-ec29-4914-adfd-28081c1109b2
  // item name :  item four
  // -- Add incident method -- //
  @override
  addIncident({required String description}) async {
    //  final reader = FileReader();
    //  // form data object to upload file
    // diop.FormData formData = diop.FormData();
    // if (pickedFiles.isNotEmpty) {
    //   reader.readAsArrayBuffer(pickedFiles[0]);
    //   reader.onLoadEnd.listen((e) async {
    //     formData = diop.FormData.fromMap({
    //       'attachment': diop.MultipartFile.fromBytes(
    //         reader.result as Uint8List,
    //         filename: pickedFiles[0].name,
    //       ),
    //       "description": description,
    //       "urgency": urgencyValue,
    //       "categoryName": sDigitalCategoryName,
    //       "digitalSubCategoryId": sDigitalSubCategoryId,
    //       "issueId": sDigitalItemId,
    //     });
    //     postIncident(formData: formData);
    //   });
    // } else {
    //   formData = diop.FormData.fromMap({
    //     'attachment': null,
    //     "description": description,
    //     "urgency": urgencyValue,
    //     "categoryName": sDigitalCategoryName,
    //     "digitalSubCategoryId": sDigitalSubCategoryId,
    //     "issueId": sDigitalItemId,
    //   });
    //   postIncident(formData: formData);
    // }

    diop.FormData formData = diop.FormData.fromMap({
      'attachment': (filesA.isNotEmpty)
          ? diop.MultipartFile.fromFile(
              filesA[0].path,
            )
          : null,
      "description": description,
      "urgency": urgencyValue,
      "categoryName": sDigitalCategoryName,
      "digitalSubCategoryId": sDigitalSubCategoryId,
      "issueId": sDigitalItemId,
    });
    postIncident(formData: formData);
  }

  addIncident2({required String description}) {
    // try {
    //   // Create a file input element
    //   final input = FileUploadInputElement()
    //     //..accept = 'image/*' // Adjust the accept attribute based on your requirements
    //     ..multiple = false;
    //
    //   // Listen for file selection
    //   input.click();
    //   input.onChange.listen((e) async {
    //     final files = input.files;
    //     if (files!.isEmpty) return;
    //
    //     final file = files[0];
    //     pickedFiles.add(file);
    //     String formattedSize = getFileSizeString(bytes: file.size);
    //     filesSizes.add(formattedSize);
    //     //filesA.add(file);
    //     final reader = FileReader();
    //     reader.readAsArrayBuffer(file);
    //     reader.onLoadEnd.listen((e) async {
    //       final diop.FormData formData = diop.FormData.fromMap({
    //         'attachment': diop.MultipartFile.fromBytes(
    //           reader.result as Uint8List,
    //           filename: file.name,
    //         ),
    //         "description": description,
    //         "urgency": urgencyValue,
    //         "categoryName": sDigitalCategoryName,
    //         "digitalSubCategoryId": sDigitalSubCategoryId,
    //         "digitalCatalogItemId": sDigitalItemId,
    //       });
    //
    //       DioHelper.postFormData(
    //         url: ApiConstants.addIncidentPath,
    //         // Replace with your server endpoint
    //         data: formData,
    //         token: pToken,
    //       ).then((value) {
    //         // print('Response status: ${value.data.statusCode}');
    //         // print('Response data: ${value.data}');
    //         Get.snackbar(
    //           "Success",
    //           "${value.data['message']}",
    //           colorText: AppColors.black2,
    //           backgroundColor: chooseToastColor(ToastStates.SUCCESS),
    //           snackPosition: SnackPosition.BOTTOM,
    //           titleText: Text(
    //             "Success",
    //             style: AppStyles.boldStyle.copyWith(color: AppColors.black2),
    //           ),
    //           messageText: Text(
    //             "${value.data['message']}",
    //             style: AppStyles.MediumStyle18.copyWith(
    //                 fontSize: 15.0, color: AppColors.black2),
    //           ),
    //         );
    //         update();
    //         Get.toNamed(AppRoutes.homeLayoutRoute);
    //       });
    //     });
    //   });
    //   update();
    // } catch (e) {
    //   print('Error: $e');
    // }
  }

  @override
  postIncident({required diop.FormData formData}) async {
    // Create a FormData object
    DioHelper.postFormData(
      url: ApiConstants.addIncidentPath,
      data: formData,
      // token from global variables
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      //print(value.data);
      log("incident created successfully");
      // if success
      // call get open tickets again from open tickets controller
      openTicketsController.getOpenTickets();
      // show  Snack Bar submitted successfully
      Get.snackbar(
        "",
        "${value.data['message']}",
        colorText: AppColors.black2,
        backgroundColor: chooseToastColor(ToastStates.SUCCESS),
        snackPosition: SnackPosition.BOTTOM,
        messageText: Text(
          "${value.data['message']}",
          style: AppStyles.MediumStyle18.copyWith(
              fontSize: 17.0, color: AppColors.black2),
        ),
        titleText: Container(),
      );

      // then nav back to home
      update();
      Get.offAllNamed(AppRoutes.homeLayoutRoute);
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

  //-- Add attachment method --//
  @override
  addAttachment() {
    // add attachment method in web
    // Create a file input element
    // final input = FileUploadInputElement()
    //   //..accept = 'image/*'
    //   ..multiple = false;
    // // Listen for file selection
    // input.click();
    // input.onChange.listen((e) async {
    //   final files = input.files;
    //   if (files!.isEmpty) return;
    //
    //   final file = files[0];
    //   String formattedSize = getFileSizeString(bytes: file.size);
    //   print(file.name);
    //   print(file.type);
    //   pickedFiles.add(file);
    //   filesSizes.add(formattedSize);
    //  // filesA.add(file);
    // });
    // attachEnabled = false;
    // update();

    pickFile().then((file) async {
      if (file != null) {
        print(file.name);
        String formattedSize = getFileSizeString(bytes: file.size);
        log(formattedSize);
        print(file.extension);
        // print(file.path);
        pickedFiles.add(file);
        filesSizes.add(formattedSize);
        filesA.add(File(file.path!));
        // print(files[0]);
      }
    });
    attachEnabled = false;
    update();
  }

  @override
  removeFileAttachment({required int index}) {
    removeFile(pickedFiles: pickedFiles, index: index);
    attachEnabled = true;
    update();
  }

  // dispose
  @override
  void dispose() {
    descriptionController.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    attachEnabled = true;
    pickedFiles = <PlatformFile>[].obs;
    filesSizes = <String>[].obs;
    filesA = [];
   // issueController = null;
    sDigitalItemName = '';
    sDigitalItemId = '';
    sDigitalCategoryName = '';
    sDigitalCategoryId = '';
    sDigitalSubCategoryName = '';
    sDigitalSubCategoryId = '';
    super.onClose();
  }
  @override
  InternalFinalCallback<void> get onDelete {
   // issueController = null;
    return super.onDelete;
  }
}
