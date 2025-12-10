import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/quiz_models.dart';
import '../data/quiz_repository.dart';

class CreateQuizController extends GetxController {
  final QuizDraftRepository repo;
  CreateQuizController(this.repo);

  final title = ''.obs;
  final description = ''.obs;
  final author = ''.obs;

  final questions = <QuizQuestion>[].obs;

  // Persistent controllers to avoid rebuilding/losing cursor while typing
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController authorController = TextEditingController();

  final List<TextEditingController> _promptControllers = [];
  final List<List<TextEditingController>> _optionControllers = [];

  @override
  void onInit() async {
    super.onInit();
    final last = await repo.loadLastDraft();
    if (last != null) {
      title.value = last.meta.title;
      description.value = last.meta.description;
      author.value = last.meta.author ?? '';
      questions.assignAll(last.questions);
      // seed controllers with loaded values
      titleController.text = title.value;
      descriptionController.text = description.value;
      authorController.text = author.value;
      _rebuildControllersFromQuestions();
    } else {
      addQuestion();
    }

    // Listen to top-level fields and persist
    titleController.addListener(() {
      title.value = titleController.text;
      _persist();
    });
    descriptionController.addListener(() {
      description.value = descriptionController.text;
      _persist();
    });
    authorController.addListener(() {
      author.value = authorController.text;
      _persist();
    });
  }

  void addQuestion() {
    questions.add(QuizQuestion(prompt: '', options: ['', ''], correctIndex: 0));
    // controllers for this new question
    _promptControllers.add(TextEditingController()..addListener(() {
      final idx = _promptControllers.length - 1;
      if (idx >= 0 && idx < questions.length) {
        updatePrompt(idx, _promptControllers[idx].text);
      }
    }));
    _optionControllers.add([
      TextEditingController()..addListener(() {
        final qIndex = _optionControllers.length - 1;
        if (qIndex >= 0 && qIndex < questions.length) {
          updateOption(qIndex, 0, _optionControllers[qIndex][0].text);
        }
      }),
      TextEditingController()..addListener(() {
        final qIndex = _optionControllers.length - 1;
        if (qIndex >= 0 && qIndex < questions.length) {
          updateOption(qIndex, 1, _optionControllers[qIndex][1].text);
        }
      }),
    ]);
    _persist();
  }

  void removeQuestion(int index) {
    if (index >= 0 && index < questions.length) {
      questions.removeAt(index);
      // dispose controllers for this question
      _promptControllers[index].dispose();
      _promptControllers.removeAt(index);
      for (final c in _optionControllers[index]) {
        c.dispose();
      }
      _optionControllers.removeAt(index);
      _persist();
    }
  }

  void updatePrompt(int index, String text) {
    final q = questions[index];
    questions[index] = QuizQuestion(prompt: text, options: q.options, correctIndex: q.correctIndex);
    _persist();
  }

  void updateOption(int qIndex, int optIndex, String text) {
    final q = questions[qIndex];
    final opts = List<String>.from(q.options);
    if (optIndex >= opts.length) {
      opts.add(text);
    } else {
      opts[optIndex] = text;
    }
    questions[qIndex] = QuizQuestion(prompt: q.prompt, options: opts, correctIndex: q.correctIndex.clamp(0, opts.length - 1));
    _persist();
  }

  void addOption(int qIndex) {
    final q = questions[qIndex];
    final opts = List<String>.from(q.options)..add('');
    questions[qIndex] = QuizQuestion(prompt: q.prompt, options: opts, correctIndex: q.correctIndex);
    // controller for new option
    final controller = TextEditingController();
    controller.addListener(() {
      updateOption(qIndex, _optionControllers[qIndex].length, controller.text);
    });
    _optionControllers[qIndex].add(controller);
    _persist();
  }

  void removeOption(int qIndex, int optIndex) {
    final q = questions[qIndex];
    final opts = List<String>.from(q.options);
    if (opts.length <= 2) return; // keep minimum 2
    opts.removeAt(optIndex);
    final newCorrect = q.correctIndex.clamp(0, opts.length - 1);
    questions[qIndex] = QuizQuestion(prompt: q.prompt, options: opts, correctIndex: newCorrect);
    // dispose controller
    _optionControllers[qIndex][optIndex].dispose();
    _optionControllers[qIndex].removeAt(optIndex);
    _persist();
  }

  void setCorrect(int qIndex, int correct) {
    final q = questions[qIndex];
    questions[qIndex] = QuizQuestion(prompt: q.prompt, options: q.options, correctIndex: correct);
    _persist();
  }

  // Share/Import disabled for MVP

  Future<void> saveDraft() async => _persist();

  UserQuizDraft _buildDraft() => UserQuizDraft(
        meta: QuizMeta(title: title.value, description: description.value, author: author.value.isEmpty ? null : author.value),
        questions: questions.toList(),
      );

  Future<void> _persist() async {
    await repo.saveDraft(_buildDraft());
  }

  // Expose controllers for view
  TextEditingController getPromptController(int index) {
    // Ensure list length
    while (_promptControllers.length <= index) {
      _promptControllers.add(TextEditingController());
    }
    final c = _promptControllers[index];
    final expected = questions[index].prompt;
    if (c.text != expected) c.text = expected;
    return c;
  }

  TextEditingController getOptionController(int qIndex, int optIndex) {
    while (_optionControllers.length <= qIndex) {
      _optionControllers.add([]);
    }
    final list = _optionControllers[qIndex];
    while (list.length <= optIndex) {
      list.add(TextEditingController());
    }
    final c = list[optIndex];
    final expected = questions[qIndex].options[optIndex];
    if (c.text != expected) c.text = expected;
    return c;
  }

  void _rebuildControllersFromQuestions() {
    // clear existing
    for (final c in _promptControllers) {
      c.dispose();
    }
    for (final row in _optionControllers) {
      for (final c in row) {
        c.dispose();
      }
    }
    _promptControllers.clear();
    _optionControllers.clear();

    for (var i = 0; i < questions.length; i++) {
      final prompt = TextEditingController(text: questions[i].prompt);
      prompt.addListener(() => updatePrompt(i, prompt.text));
      _promptControllers.add(prompt);

      final opts = <TextEditingController>[];
      for (var j = 0; j < questions[i].options.length; j++) {
        final oc = TextEditingController(text: questions[i].options[j]);
        final qi = i;
        final oj = j;
        oc.addListener(() => updateOption(qi, oj, oc.text));
        opts.add(oc);
      }
      _optionControllers.add(opts);
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    authorController.dispose();
    for (final c in _promptControllers) {
      c.dispose();
    }
    for (final row in _optionControllers) {
      for (final c in row) {
        c.dispose();
      }
    }
    super.onClose();
  }
}
