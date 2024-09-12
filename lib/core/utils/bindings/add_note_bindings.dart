import 'package:get/get.dart';
import '../../../controllers/note/add_note_controller.dart';

class AddNoteBindings implements Bindings {
  @override
  //Bindings are like a box with the dependencies we needed.
  void dependencies() {
    Get.put(AddNoteControllerImp(), permanent: false);
  }
}
