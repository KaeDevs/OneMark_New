import 'package:flutter/foundation.dart';

/// Core models kept simple and serializable.
/// Ready to plug in a remote data source later.

@immutable
class TagOption {
  final String id;
  final String label;
  final bool selectable;
  const TagOption({required this.id, required this.label, this.selectable = true});
}

@immutable
class TagGroup {
  final String id;
  final String title;
  final List<TagOption> options;
  const TagGroup({required this.id, required this.title, required this.options});
}

/// Selection state across steps: board -> standard -> subject -> lesson
@immutable
class ChoicePath {
  final String? board;
  final String? standard;
  final String? subject;
  final String? lesson;

  const ChoicePath({this.board, this.standard, this.subject, this.lesson});

  ChoicePath copyWith({String? board, String? standard, String? subject, String? lesson}) =>
      ChoicePath(
        board: board ?? this.board,
        standard: standard ?? this.standard,
        subject: subject ?? this.subject,
        lesson: lesson ?? this.lesson,
      );

  Map<String, String> toQuery() => {
        if (board != null) 'board': board!,
        if (standard != null) 'standard': standard!,
        if (subject != null) 'subject': subject!,
        if (lesson != null) 'lesson': lesson!,
      };
}
