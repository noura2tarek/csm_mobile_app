import 'package:csm_app/data/data_source/remote/api_constants.dart';
import 'package:get/get.dart';
import '../../core/values/values.dart';
import '../../data/data_source/remote/dio_helper.dart';
import '../../data/models/knowledge_details_model.dart';
import '../../data/models/knowledge_model.dart';

abstract class KnowledgeDetailsController extends GetxController {
  //get knowledge details
  getKnowledgeDetails();

  // get knowledge notes
  // getKnowledgeNotes();
  // On Refresh
  Future<void> onRefresh();
}

class KnowledgeDetailsControllerImp extends KnowledgeDetailsController {
  late String guiId;
  late String id;
  late String authorId;

  @override
  void onInit() {
    guiId = Get.arguments['guiId'];
    id = Get.arguments['id'];
    getKnowledgeDetails();
    //getKnowledgeNotes();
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
      print('guid of knowledge is ${knowledgeDetailsData?.guiId}');
      update();
    }).catchError((error) {});
  }

// -- Get Knowledge Notes method --//
//   NotesModel? notesModel;
//   List<NoteData> ticketNotes = [];
//
//   @override
//   getKnowledgeNotes() {
//     DioHelper.getData(
//       url: ticketType == "request"
//           ? ApiConstants.getRequestNotesPath(id: id)
//           : ApiConstants.getIncidentNotesPath(id: id),
//       token: pToken,
//     ).then((value) {
//       notesModel = NotesModel.fromJson(value.data);
//       ticketNotes = notesModel!.data!;
//       update();
//     }).catchError((error) {});
//   }

  @override
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    getKnowledgeDetails();
    // getKnowledgeNotes();
    update();
  }

  @override
  void onClose() {
    knowledgeDetailsModel = null;
    //notesModel = null;
    super.onClose();
  }
}
