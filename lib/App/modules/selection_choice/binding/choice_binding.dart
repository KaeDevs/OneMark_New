import 'package:get/get.dart';
import '../controller/choice_controller.dart';
import '../data/selection_repository.dart';
import '../data/selection_persistence.dart';
import '../data/selection_repository.dart' show RemoteSelectionRepository;

class ChoiceBinding extends Bindings {
  @override
  void dependencies() {
    // Register repository; use fenix so it is recreated after disposal
    Get.lazyPut<SelectionRepository>(() => RemoteSelectionRepository(), fenix: true);
    // Persist selection path between visits
    Get.lazyPut<SelectionPersistence>(() => SelectionPersistence(), fenix: true);
    // Bind controller (recreate if needed via fenix dependencies)
    Get.put(ChoiceController(Get.find<SelectionRepository>(), Get.find<SelectionPersistence>()), permanent: true);
  }
}
