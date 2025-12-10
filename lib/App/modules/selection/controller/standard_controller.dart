import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class StandardController extends GetxController {
  RxList<String> standards = <String>[].obs;
  RxBool isLoading = true.obs;

  final String board;

  StandardController(this.board);

  @override
  void onInit() {
    fetchStandards();
    super.onInit();
  }

  Future<void> fetchStandards() async {
    isLoading.value = true;
    try {
      final response = await http.get(
        Uri.parse("http://192.168.1.4:3000/api/boards/$board/standards"),
      );
      if (response.statusCode == 200) {
        standards.value = List<String>.from(json.decode(response.body));
      } else {
        Get.snackbar("Error", "Failed to load standards");
      }
    } catch (e) {
      Get.snackbar("Error", "Unable to connect to server");
    } finally {
      isLoading.value = false;
    }
  }
}
