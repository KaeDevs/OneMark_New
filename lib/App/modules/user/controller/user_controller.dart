

import 'package:get/get.dart';


class UserController extends GetxController {
  RxString name = 'User'.obs;
  RxBool isGuest = false.obs;

  void setUser(String userName, {bool guest = false}) {
    name.value = userName;
    isGuest.value = guest;
  }

  void logout() {
    name.value = '';
    isGuest.value = false;
  }
}
