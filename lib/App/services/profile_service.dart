import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileService extends GetxService {
  late SharedPreferences _prefs;

  final RxString name = ''.obs;
  final RxInt quizzesTaken = 0.obs;
  final RxDouble avgScore = 0.0.obs; // store as fraction 0..1

  Future<ProfileService> init() async {
    _prefs = await SharedPreferences.getInstance();
    name.value = _prefs.getString('profile.name') ?? '';
    quizzesTaken.value = _prefs.getInt('stats.quizzesTaken') ?? 0;
    avgScore.value = _prefs.getDouble('stats.avgScore') ?? 0.0;
    return this;
  }

  Future<void> setName(String v) async {
    name.value = v;
    await _prefs.setString('profile.name', v);
  }

  Future<void> recordResult({required int score, required int total}) async {
    if (total <= 0) return;
    final count = quizzesTaken.value;
    final prevAvg = avgScore.value;
    final current = score / total;
    final newAvg = count == 0 ? current : ((prevAvg * count) + current) / (count + 1);
    quizzesTaken.value = count + 1;
    avgScore.value = newAvg;
    await _prefs.setInt('stats.quizzesTaken', quizzesTaken.value);
    await _prefs.setDouble('stats.avgScore', avgScore.value);
  }
}
