import 'package:get/get.dart';
import '../data/data_source/remote/dio_helper.dart';
import 'auth/login_controller.dart';

abstract class TicketDetailsController extends GetxController {
  getTicketDetails({required ticketId});
  addNoteToTicket();
}

class TicketDetailsControllerImp extends TicketDetailsController {
  // to get the value of user token
  LoginControllerImp loginControllerImp = Get.find();
  @override
  void onInit() {
    super.onInit();
  }


  @override
  addNoteToTicket() {

  }

  @override
  getTicketDetails({required ticketId}) {
    // DioHelper.getData(
    //   url: "",
    //   data: {
    //     "cn": ticketId,
    //   },
    //   token: loginControllerImp.loginToken?? "",
    // ).then((value) {
    //   categoryModel = DigitalCategoryModel.fromJson(value.data);
    //   print(categoryModel);
    //   print(categoryModel!.data!.length);  // list of categories
    //   categoriesList = categoryModel!.data;
    //   update();
    // }).catchError((error) {
    //   print(error.toString());
    // });

  }


}
