import 'package:csm_app/core/localization/locale_controller.dart';
import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:csm_app/data/models/knowledge_model.dart';
import 'package:get/get.dart';
import '../../core/functions/functions.dart';
import '../../core/utils/app_routes.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/data_source/static/values/values.dart';

abstract class KnowledgeBaseController extends GetxController {
  // Get all knowledge
  getKnowledgeBase();

  onKnowledgeSelected({
    required bool selected,
    required String knowledgeCategory,
  });

  // get knowledge details
  goToKnowledgeDetails({
    required String guiId,
    required String? id,
  });

  // go to search knowledge page
  goToSearchKnPage();
}

class KnowledgeBaseControllerImp extends KnowledgeBaseController {
  late KnowledgeModel knowledgeDataModel;
  late LocaleController localeController;
  List<KnowledgeData> knowledgeList = [];
  late bool knowledgeLoading;

  @override
  void onInit() async {
    localeController = Get.find();
    knowledgeLoading = false;
    bool networkConnection = await checkInternetC();
    if (networkConnection == true) {
      await getKnowledgeBase();
    }
    super.onInit();
  }

  List<String> knowledgeStrings = [];

  //-- Get all knowledge method --//
  @override
  getKnowledgeBase() async {
    knowledgeLoading = true;
    await DioHelper.getData(
      url: ApiConstants.knowledgeBasePath,
      token: pToken,
      lang: (localeController.languageValue == 'English') ? 'en' : 'ar',
    ).then((value) {
      knowledgeLoading = false;
      knowledgeDataModel = KnowledgeModel.fromJson(value.data);
      knowledgeList = knowledgeDataModel.data!;
      // Add strings items of each knowledge
      for (var element in knowledgeList) {
        // keywords
        if (element.keywords != null) {
          for (String word in element.keywords!) {
            knowledgeStrings.add(word);
          }
        }
        if (element.knowledgeType == 'how-to' &&
            element.knowledgeType != null) {
          knowledgeStrings.add(element.question ?? "");
          knowledgeStrings.add(element.answer ?? "");
        }
        if (element.knowledgeType == 'known-error' &&
            element.knowledgeType != null) {
          knowledgeStrings.add(element.error ?? "");
          knowledgeStrings.add(element.rootCause ?? "");
        }
        if (element.knowledgeType == 'problem-and-resolution' &&
            element.knowledgeType != null) {
          knowledgeStrings.add(element.problem ?? "");
          knowledgeStrings.add(element.resolution ?? "");
        }
      }
      update();
    }).catchError((error) {
      knowledgeLoading = false;
      update();
    });
  }

  @override
  goToKnowledgeDetails({required String? guiId, required String? id}) {
    // nav to knowledge details
    Get.toNamed(AppRoutes.knowledgeDetailsRoute, arguments: {
      'guiId': guiId,
      'id': id,
    });
  }

  //-- OnKnowledgeSelected method --//
  final List<String> selectedKnowledgeCategories = [];

  @override
  onKnowledgeSelected(
      {required bool selected, required String knowledgeCategory}) {
    if (selected) {
      selectedKnowledgeCategories.add(knowledgeCategory);
    } else {
      selectedKnowledgeCategories.remove(knowledgeCategory);
    }
    update();
  }

  @override
  goToSearchKnPage() {
    Get.toNamed(AppRoutes.searchKnowledgeRoute);
  }
}
