import 'package:get/get.dart';
import 'package:note_app/features/note_controller.dart';

class NoteBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NoteController>(() => NoteController());
  }
}
