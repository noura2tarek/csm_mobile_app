import 'package:get/get.dart';
import '../data/models/open_tickets_model.dart';

abstract class TicketDetailsController extends GetxController {
  getTicketDetails({required ticketId});
  addNoteToTicket();
  // get notes method
}

class TicketDetailsControllerImp extends TicketDetailsController {
  // to get the value of user token
  //LoginControllerImp loginControllerImp = Get.find();
  late TicketData ticketModel;

  @override
  void onInit() {
    ticketModel = Get.arguments['ticketModel'];
    super.onInit();
  }
//Add Request Note Body :
// requestId, authorId, noteTxt
// + noteAttachement (file)
// -- add request note method --//
  @override
  addNoteToTicket() {
    //DioHelper.postData(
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
