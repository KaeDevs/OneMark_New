import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class SubjectController extends GetxController {
  RxList<String> subjects = <String>[].obs;
  RxBool isLoading = true.obs;

  final String board;
  final String standard;

  SubjectController({required this.board, required this.standard});

  @override
  void onInit() {
    fetchSubjects();
    super.onInit();
  }

  Future<void> fetchSubjects() async {
    try {
        final uri = Uri.parse(
          'http://192.168.1.4:3000/api/boards/$board/standards/$standard/subjects');
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        subjects.value = List<String>.from(json.decode(response.body));
      } else {
        print("failed yesh");
        Get.snackbar("Error", "Failed to load subjects");
      }
    } catch (e) {
        print("failed yesh 22");
      Get.snackbar("Error", "Unable to connect to server");
    } finally {
      isLoading.value = false;
    }
  }
}
