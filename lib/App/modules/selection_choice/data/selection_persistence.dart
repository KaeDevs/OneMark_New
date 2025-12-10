import 'package:shared_preferences/shared_preferences.dart';
import 'selection_models.dart';

class SelectionPersistence {
  static const _kBoard = 'choice.board';
  static const _kStandard = 'choice.standard';
  static const _kSubject = 'choice.subject';
  static const _kLesson = 'choice.lesson';

  Future<void> save(ChoicePath path) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kBoard, path.board ?? '');
    await sp.setString(_kStandard, path.standard ?? '');
    await sp.setString(_kSubject, path.subject ?? '');
    await sp.setString(_kLesson, path.lesson ?? '');
  }

  Future<ChoicePath> load() async {
    final sp = await SharedPreferences.getInstance();
    String? read(String key) {
      final v = sp.getString(key);
      if (v == null || v.isEmpty) return null;
      return v;
    }
    return ChoicePath(
      board: read(_kBoard),
      standard: read(_kStandard),
      subject: read(_kSubject),
      lesson: read(_kLesson),
    );
  }

  Future<void> clear() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_kBoard);
    await sp.remove(_kStandard);
    await sp.remove(_kSubject);
    await sp.remove(_kLesson);
  }
}
