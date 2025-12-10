import 'package:get/get.dart';
import '../controller/create_quiz_controller.dart';
import '../data/quiz_repository.dart';

class CreateQuizBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuizDraftRepository>(() => InMemoryQuizDraftRepository());
    Get.put(CreateQuizController(Get.find<QuizDraftRepository>()));
  }
}
