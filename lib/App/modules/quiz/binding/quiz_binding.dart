

import 'package:get/get.dart';


import '../controller/quiz_controller.dart';

class quizBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(QuizController());
  }
}