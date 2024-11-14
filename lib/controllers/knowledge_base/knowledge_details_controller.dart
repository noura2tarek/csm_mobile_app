import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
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
  late String authorId;
  late CancelToken cancelToken;
  RxBool isDownloading = false.obs;
  RxBool fileExists = false.obs;
  RxDouble progress = 0.0.obs;
  late String filePath;

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    id = Get.arguments['id'];
    getKnowledgeDetails();
    cancelToken = CancelToken();

    super.onInit();
  }

  // -- Get Knowledge Details method --//
  KnowledgeDetailsModel? knowledgeDetailsModel;
  KnowledgeData? knowledgeDetailsData;

  bool isLoading = false;

  @override
  getKnowledgeDetails() {
    isLoading = true;
    DioHelper.getData(
      url: ApiConstants.getKnowledgeDetailsPath(guiId: guiId),
      token: pToken,
    ).then((value) {
      isLoading = false;
      knowledgeDetailsModel = KnowledgeDetailsModel.fromJson(value.data);
      knowledgeDetailsData = knowledgeDetailsModel?.data!;
      update();
    }).catchError((error) {});
  }

  //-- On Refresh --//
  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getKnowledgeDetails();
    update();
  }

  @override
  void onClose() {
    knowledgeDetailsModel = null;
    super.onClose();
  }
}
