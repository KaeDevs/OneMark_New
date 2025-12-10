import 'quiz_models.dart';

abstract class QuizDraftRepository {
  Future<void> saveDraft(UserQuizDraft draft);
  Future<UserQuizDraft?> loadLastDraft();
  Future<void> clear();
}

class InMemoryQuizDraftRepository implements QuizDraftRepository {
  UserQuizDraft? _cache;

  @override
  Future<void> saveDraft(UserQuizDraft draft) async {
    _cache = draft;
  }

  @override
  Future<UserQuizDraft?> loadLastDraft() async => _cache;

  @override
  Future<void> clear() async {
    _cache = null;
  }
}

class QuizValidator {
  static String? validate(UserQuizDraft draft) {
    if (draft.meta.title.trim().isEmpty) return 'Title is required';
    if (draft.questions.isEmpty) return 'Add at least one question';
    for (var i = 0; i < draft.questions.length; i++) {
      final q = draft.questions[i];
      if (q.prompt.trim().isEmpty) return 'Question ${i + 1}: prompt is empty';
      if (q.options.length < 2) return 'Question ${i + 1}: need at least 2 options';
      if (q.correctIndex < 0 || q.correctIndex >= q.options.length) return 'Question ${i + 1}: invalid correct option';
      if (q.options.any((o) => o.trim().isEmpty)) return 'Question ${i + 1}: empty option text';
    }
    return null;
  }
}
