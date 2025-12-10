import 'selection_models.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../../config/app_config.dart';

/// Abstraction to allow swapping local/remote sources later
abstract class SelectionRepository {
  Future<List<TagOption>> fetchBoards();
  Future<List<TagOption>> fetchStandards(String boardId);
  Future<List<TagOption>> fetchSubjects(String boardId, String standardId);
  Future<List<TagOption>> fetchLessons(String boardId, String standardId, String subjectId);
}

/// Remote repository: fetches data from API; no predefined values.
class RemoteSelectionRepository implements SelectionRepository {
  final String baseUrl;
  RemoteSelectionRepository({String? baseUrl}) : baseUrl = baseUrl ?? AppConfig.apiBaseUrl;

  List<TagOption> _toOptions(List<dynamic> arr) => arr
      .map((e) => e.toString())
      .map((id) => TagOption(id: id, label: id))
      .toList();

  @override
  Future<List<TagOption>> fetchBoards() async {
    final uri = Uri.parse('$baseUrl/api/boards');
    late final http.Response res;
    try {
      res = await http.get(uri).timeout(const Duration(seconds: 10));
    } on Exception {
      // Gracefully handle timeouts or connectivity issues (e.g., maintenance)
      return const <TagOption>[];
    }
    
    if (res.statusCode == 200) {
      return _toOptions(json.decode(res.body) as List);
    }
    if (res.statusCode == 204) return const <TagOption>[];
    throw Exception('Failed to load boards (${res.statusCode})');
  }

  @override
  Future<List<TagOption>> fetchStandards(String boardId) async {
    final uri = Uri.parse('$baseUrl/api/boards/$boardId/standards');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      return _toOptions(json.decode(res.body) as List);
    }
    if (res.statusCode == 204) return const <TagOption>[];
    throw Exception('Failed to load standards (${res.statusCode})');
  }

  @override
  Future<List<TagOption>> fetchSubjects(String boardId, String standardId) async {
    final uri = Uri.parse('$baseUrl/api/boards/$boardId/standards/$standardId/subjects');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      return _toOptions(json.decode(res.body) as List);
    }
    if (res.statusCode == 204) return const <TagOption>[];
    throw Exception('Failed to load subjects (${res.statusCode})');
  }

  @override
  Future<List<TagOption>> fetchLessons(String boardId, String standardId, String subjectId) async {
    final uri = Uri.parse('$baseUrl/api/boards/$boardId/standards/$standardId/subjects/$subjectId/lessons');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      return _toOptions(json.decode(res.body) as List);
    }
    if (res.statusCode == 204) return const <TagOption>[];
    throw Exception('Failed to load lessons (${res.statusCode})');
  }
}
