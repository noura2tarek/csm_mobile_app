import 'package:csm_app/controllers/knowledge_base/knowledge_base_controller.dart';
import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/data_source/remote/api_constants.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';
import '../../data/models/knowledge_model.dart';

abstract class SearchKnController extends GetxController {
  // Search method
  searchKn({required String? searchKey});

  refreshCancel({required TextEditingController controller});

  goToKnowledgeDetails({
    required String? guiId,
    required String? id,
  });
}

class SearchKnControllerImp extends SearchKnController {
  late TextEditingController searchController;

  // knowledge data
  late KnowledgeModel knowledgeModel;
  late RxList<KnowledgeData> knowledgeList;
  late LocaleController localeController;
  late Rx<String> noResults;
  late KnowledgeBaseControllerImp knowledgeBaseControllerImp;
  List<String> knowledgeStrings = [];

  @override
  void onInit() {
    searchController = TextEditingController();
    localeController = Get.find<LocaleController>();
    knowledgeBaseControllerImp = Get.find<KnowledgeBaseControllerImp>();
    knowledgeStrings = knowledgeBaseControllerImp.knowledgeStrings;
    knowledgeList = <KnowledgeData>[].obs;
    noResults = ''.obs;
    // language = localeController.languageValue;
    super.onInit();
  }

  //-- Search method --//
  @override
  searchKn({required String? searchKey}) {
    noResults('');
    DioHelper.getData(
      url: ApiConstants.searchKnowledgePath(),
      // get token from public variables
      token: pToken,
      query: {
        'key': searchKey,
      },
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      knowledgeModel = KnowledgeModel.fromJson(value.data);
      knowledgeList.value = knowledgeModel.data!;
    }).catchError((error) {
      noResults('143'.tr);
      //log("error occurred =============");
    });
  }

  //-- Go to knowledge details --//
  @override
  goToKnowledgeDetails({required String? guiId, required String? id}) {
    // nav to knowledge details
    knowledgeBaseControllerImp.goToKnowledgeDetails(
      guiId: guiId,
      id: id,
    );
  }

  bool cancelView = false;

  @override
  refreshCancel({required TextEditingController controller}) {
    if (controller.text.isEmpty) {
      cancelView = false;
    } else {
      cancelView = true;
    }
    update();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    knowledgeList = <KnowledgeData>[].obs;
    super.onClose();
  }
}
