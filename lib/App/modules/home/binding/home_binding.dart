
import 'package:get/get.dart';

import '../../board/controller/board_controller.dart';
import '../../profile/controller/profile_controller.dart';
import '../../selection_choice/data/selection_repository.dart';
import '../../user/controller/user_controller.dart';
import '../controller/home_controller.dart';

class HomeBinding extends Bindings{
  @override
  void dependencies() {
    
    Get.put(HomeController());
    Get.lazyPut<SelectionRepository>(() => RemoteSelectionRepository());
    Get.put(UserController());
    Get.put(BoardController());
    Get.lazyPut(()=>ProfileController());
    
  }
  
}