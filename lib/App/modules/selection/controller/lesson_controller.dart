import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class LessonController extends GetxController {
  RxList<String> lessons = <String>[].obs;
  RxBool isLoading = true.obs;

  final String board;
  final String standard;
  final String subject;

  LessonController({
    required this.board,
    required this.standard,
    required this.subject,
  });

  @override
  void onInit() {
    fetchLessons();
    super.onInit();
  }

  Future<void> fetchLessons() async {
    try {
        final uri = Uri.parse(
          'http://192.168.1.4:3000/api/boards/$board/standards/$standard/subjects/$subject/lessons');
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        lessons.value = List<String>.from(json.decode(response.body));
      } else {
        Get.snackbar("Error", "Failed to load lessons");
      }
    } catch (e) {
      Get.snackbar("Error", "Unable to connect to server");
    } finally {
      isLoading.value = false;
    }
  }
}
