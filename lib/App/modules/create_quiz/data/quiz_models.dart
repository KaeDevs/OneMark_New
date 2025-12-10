import 'dart:convert';

class QuizMeta {
  String title;
  String description;
  String? author;
  QuizMeta({required this.title, required this.description, this.author});

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'author': author,
      };
}

class QuizQuestion {
  String prompt;
  List<String> options;
  int correctIndex;
  QuizQuestion({required this.prompt, required this.options, required this.correctIndex});

  Map<String, dynamic> toJson() => {
        'prompt': prompt,
        'options': options,
        'correctIndex': correctIndex,
      };
}

class UserQuizDraft {
  QuizMeta meta;
  List<QuizQuestion> questions;
  UserQuizDraft({required this.meta, required this.questions});

  Map<String, dynamic> toJson() => {
        'meta': meta.toJson(),
        'questions': questions.map((q) => q.toJson()).toList(),
      };

  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toJson());
}
