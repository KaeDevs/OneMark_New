

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:get/get.dart';

class BoardController extends GetxController{
  RxList boards = [].obs;
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    // print("Hello");
    fetchBoards();
    super.onInit();
  }

  Future<void> fetchBoards() async {
  print("Fetching boards...");
  try {
    final response = await http.get(Uri.parse('http://192.168.1.4:3000/api/boards'));

    print("Status code: ${response.statusCode}");
    print("Response body: ${response.body}");
    if (response.statusCode == 200) {
      boards.value = List<String>.from(json.decode(response.body));
      isLoading.value = false;
    } else {
      print("Server error: ${response.statusCode}");
      Get.snackbar("Error", "Server error: ${response.statusCode}");
      isLoading.value = false;
    }
  } catch (e) {
    print("Exception caught: $e");
    Get.snackbar("Error", "Unable to connect to server");
    isLoading.value = false;
  }
}



}