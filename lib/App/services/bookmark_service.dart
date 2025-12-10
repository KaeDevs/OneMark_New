// import 'dart:convert';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../modules/quiz/data/question_model.dart';

// class BookmarkItem {
//   final String id;
//   final String prompt;
//   final List<String> options;
//   final int correctIndex;
//   final int timestamp; // epoch millis

//   BookmarkItem({
//     required this.id,
//     required this.prompt,
//     required this.options,
//     required this.correctIndex,
//     required this.timestamp,
//   });

//   Map<String, dynamic> toMap() => {
//         'id': id,
//         'prompt': prompt,
//         'options': options,
//         'correctIndex': correctIndex,
//         'timestamp': timestamp,
//       };

//   static BookmarkItem fromMap(Map<String, dynamic> map) => BookmarkItem(
//         id: map['id'] as String,
//         prompt: map['prompt'] as String,
//         options: List<String>.from(map['options'] as List),
//         correctIndex: map['correctIndex'] as int,
//         timestamp: map['timestamp'] as int,
//       );
// }

// class BookmarkService extends GetxService {
//   static const String _key = 'bookmarks';
//   late SharedPreferences _prefs;
//   final RxList<BookmarkItem> bookmarks = <BookmarkItem>[].obs;

//   Future<BookmarkService> init() async {
//     _prefs = await SharedPreferences.getInstance();
//     _load();
//     return this;
//   }

//   void _load() {
//     final list = _prefs.getStringList(_key) ?? <String>[];
//     final items = list.map((e) => BookmarkItem.fromMap(json.decode(e) as Map<String, dynamic>)).toList();
//     bookmarks.assignAll(items);
//   }

//   Future<void> _persist() async {
//     final list = bookmarks.map((b) => json.encode(b.toMap())).toList();
//     await _prefs.setStringList(_key, list);
//   }

//   String _computeId(Question question) => question.id;

//   bool isBookmarked(Question question) {
//     final id = _computeId(question);
//     return bookmarks.any((b) => b.id == id);
//   }

//   Future<void> addQuestion(Question question) async {
//     final id = _computeId(question);
//     if (bookmarks.any((b) => b.id == id)) return;
//     bookmarks.add(BookmarkItem(
//       id: question.id,
//       prompt: question.prompt,
//       options: question.options,
//       correctIndex: question.correctIndex,
//       timestamp: DateTime.now().millisecondsSinceEpoch,
//     ));
//     await _persist();
//   }

//   Future<void> removeById(String id) async {
//     bookmarks.removeWhere((b) => b.id == id);
//     await _persist();
//   }
// }
