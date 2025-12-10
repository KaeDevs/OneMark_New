import 'package:get/get.dart';

class SelectionController extends GetxController {
  var board = ''.obs;
  var standard = ''.obs;
  var subject = ''.obs;
  var lesson = ''.obs;

  void resetToBoard() {
    standard.value = '';
    subject.value = '';
    lesson.value = '';
  }

  void resetToStandard() {
    subject.value = '';
    lesson.value = '';
  }

  // and so on...
}
