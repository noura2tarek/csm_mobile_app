import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:get/get.dart';
import '../../core/localization/locale_controller.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/knowledge_details_model.dart';
import '../../data/models/knowledge_model.dart';

abstract class KnowledgeDetailsController extends GetxController {
  //get knowledge details
  getKnowledgeDetails();

  // On Refresh
  Future<void> onRefresh();
}

class KnowledgeDetailsControllerImp extends KnowledgeDetailsController {
  late String guiId;
  late String id;
  late LocaleController localeController;

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    id = Get.arguments['id'];
    localeController = Get.find<LocaleController>();
    super.onInit();
  }
  @override
  void onReady() {
    getKnowledgeDetails();
    super.onReady();
  }

  // -- Get Knowledge Details method --//
  KnowledgeDetailsModel? knowledgeDetailsModel;
  KnowledgeData? knowledgeDetailsData;

  bool isLoading = false;

  @override
  getKnowledgeDetails() {
    isLoading = true;
    update();
    DioHelper.getData(
      url: ApiConstants.getKnowledgeDetailsPath(guiId: guiId),
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      isLoading = false;
      knowledgeDetailsModel = KnowledgeDetailsModel.fromJson(value.data);
      knowledgeDetailsData = knowledgeDetailsModel?.data!;
      update();
    }).catchError((error) {
      isLoading = false;
      update();
    });
  }

  //-- On Refresh --//
  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getKnowledgeDetails();
  }

  @override
  void onClose() {
    knowledgeDetailsModel = null;
    super.onClose();
  }
}
