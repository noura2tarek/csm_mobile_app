import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/contract_model.dart';

abstract class ContractsController extends GetxController {
  getUserContracts();

// goToContractDetails({
//   required String guiId,
//   required String ticketType,
//   required String? id,
// });
}

class ContractsControllerImp extends ContractsController {
  late ContractModel contractModel;
  late LocaleController localeController;
  RxList<ContractData> contractsList = <ContractData>[].obs;

  @override
  void onInit() {
    localeController = Get.find<LocaleController>();
    super.onInit();
  }

  @override
  void onReady() async {
    bool networkConnection = await checkInternetC();
    if (networkConnection == true) {
      getUserContracts();
    }
    super.onReady();
  }

  Rx<bool> contractsLoading = false.obs;

  @override
  getUserContracts() {
    contractsLoading(true);
    update();
    DioHelper.getData(
      url: ApiConstants.getUserContractsPath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      contractsLoading(false);
      contractModel = ContractModel.fromJson(value.data);
      contractsList.value = contractModel.data!;
      print('log contracts ============================');
      update();
    }).catchError((_) {
      contractsLoading(false);
      update();
    });
  }

// @override
// goToContractDetails(
//     {required String? guiId,
//     required String? ticketType,
//     required String? id}) {
//   // nav to ticket details screen
//   Get.toNamed(AppRoutes.ticketDetailsRoute, arguments: {
//     'guiId': guiId,
//     'id': id,
//     'ticketType': ticketType,
//   });
// }
}
