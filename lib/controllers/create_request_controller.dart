import 'package:csm_app/data/models/item_question_model.dart';
import 'package:get/get.dart';
import '../../core/utils/app_routes.dart';
import '../data/data_source/remote/dio_helper.dart';
import 'auth/login_controller.dart';

abstract class CreateRequestController extends GetxController {
  // add request method
  addRequest(
      {required String digitalCategoryId,
      required String digitalSubCategoryId,
      required String digitalItemId});

  getItemQuestions({required String itemId});
}

class CreateRequestControllerImp extends CreateRequestController {
  // to get the value of user token
  LoginControllerImp loginControllerImp = Get.find();
  late ItemQuestionModel itemQuestionModel;
  late List<QuestionData> questionsList;

  @override
  void onInit() {
    super.onInit();
  }

  // List<items>? itemQuestionsList;
  // or issueQuestionsList from the same method and API
  @override
  getItemQuestions({required String itemId}) {
    // DioHelper.getData(
    //   url:  ApiConstants.getItemQuestions,
    //   query: {
    //     "itemId": itemId,
    //   },
    //   token: loginControllerImp.loginToken,
    // ).then((value) {
    //   itemQuestionModel = ItemQuestionModel.fromJson(value.data);
    //    print(itemQuestionModel);
    //   // print(categoryModel!.data!.length);  // list of categories
    //   questionsList = itemQuestionModel.data!;
    //   update();
    //   // nav to questions -- create request details screen
    //   Get.toNamed(AppRoutes.createRequestRoute);
    // }).catchError((error) {
    //   print(error.toString());
    // });
    //nav to questions -- create request details screen
       Get.toNamed(AppRoutes.createRequestRoute);
  }

  @override
  addRequest(
      {required String digitalCategoryId,
      required String digitalSubCategoryId,
      required String digitalItemId}) {
    DioHelper.postData(
      url: "http://localhost:5000/api/v1/request/addRequest",
      data: {
        "digitalCategoryId": digitalCategoryId,
        "digitalSubCategoryId": digitalSubCategoryId,
        "digitalItemId": digitalItemId,
        "questionsAndAnswers": questionsList.forEach((element) {
          element.toJson();
        }) as List,
      },
      token: loginControllerImp.loginToken,
    ).then((value) {
      // categoryModel = DigitalCategoryModel.fromJson(value.data);
      // print(categoryModel);
      update();
      // nav to questions -- create request details screen
      Get.toNamed(AppRoutes.homeLayoutRoute);
    }).catchError((error) {
      print(error.toString());
    });
  }
}
