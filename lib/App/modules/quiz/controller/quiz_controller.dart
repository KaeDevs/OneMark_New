import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../config/app_config.dart';
import '../data/test_question_bank.dart';
import '../data/question_model.dart';
import '../../../routes/app_routes.dart';
import '../../../services/profile_service.dart';

class QuizController extends GetxController {
  final board = Get.arguments['board'];
  final standard = Get.arguments['standard'];
  final subject = Get.arguments['subject'];
  final lesson = Get.arguments['lesson'];

  RxList<Question> questions = <Question>[].obs;
  RxInt currentIndex = 0.obs;
  RxInt score = 0.obs;
  RxBool isLoading = true.obs;
  RxBool showResult = false.obs;

  // 🔹 Add this for tracking selected option
  RxInt selectedOption = (-1).obs;
  RxList<int> selectedAnswers = <int>[].obs;
  @override
  void onInit() {
    super.onInit();
    fetchQuestions();
  }

  Future<void> fetchQuestions() async {
    isLoading.value = true;
    
    if (AppConfig.quizTestMode) {
      // Use local test bank for testing mode
      await Future<void>.delayed(const Duration(milliseconds: 150));
      questions.value = TestQuestionBank.questions(
        board: board,
        standard: standard,
        subject: subject,
        lesson: lesson,
      );
      isLoading.value = false;
      return;
    }

    final url = Uri.parse(
      '${AppConfig.apiBaseUrl}/api/questions?board=$board&standard=$standard&subject=$subject&lesson=$lesson');
    try {
      final res = await http.get(url);
      if (res.statusCode == 200) {
        final data = json.decode(res.body) as List;
        questions.value = data.map((e) => Question.fromJson(e as Map<String, dynamic>)).toList();
      } else {
        Get.snackbar("Error", "Failed to load questions");
      }
    } catch (e) {
      Get.snackbar("Error", "Connection failed");
    } finally {
      isLoading.value = false;
    }
  }

  // 🔹 New method to set selected option
  void selectOption(int index) {
    selectedOption.value = index;
  }

  // 🔹 Check and move to next or show result
  
void submitAnswer() {
  final currentQuestion = questions[currentIndex.value];
  selectedAnswers.add(selectedOption.value); // save selected

  if (selectedOption.value == currentQuestion.correctIndex) {
    score.value++;
  }

  if (currentIndex.value < questions.length - 1) {
    currentIndex.value++;
    selectedOption.value = -1;
  } else {
    // Record stats and navigate to result page with details
    if (Get.isRegistered<ProfileService>()) {
      final total = questions.length;
      Get.find<ProfileService>().recordResult(score: score.value, total: total);
    }
    Get.offNamed(AppRoutes.RESULT, arguments: {
      'score': score.value,
      'questions': questions.map((q) => q.toJson()).toList(),
      'selectedAnswers': selectedAnswers.toList(),
      'originalArgs': {
        'board': board,
        'standard': standard,
        'subject': subject,
        'lesson': lesson,
      },
    });
  }
}

  void resetQuiz() {
    currentIndex.value = 0;
    score.value = 0;
    showResult.value = false;
    selectedOption.value = -1;
    selectedAnswers.clear();
  }
}
