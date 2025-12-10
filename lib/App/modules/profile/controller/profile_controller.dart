import 'package:get/get.dart';
import '../../../services/profile_service.dart';

class ProfileController extends GetxController {
  final ProfileService profile = Get.find<ProfileService>();

  RxString get name => profile.name;
  RxInt get quizzesTaken => profile.quizzesTaken;
  RxDouble get avgScore => profile.avgScore;
  // Bookmarks removed for now; keep Question.id for future use

  Future<void> setName(String v) => profile.setName(v);
}
