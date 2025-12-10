import 'package:get/get.dart';
import '../data/selection_models.dart';
import '../data/selection_repository.dart';
import '../data/selection_persistence.dart';

class ChoiceController extends GetxController {
  final SelectionRepository repo;
  final SelectionPersistence store;
  ChoiceController(this.repo, this.store);

  final Rx<ChoicePath> path = const ChoicePath().obs;
  final RxList<TagGroup> groups = <TagGroup>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() async {
    super.onInit();
    // Start with persisted state if available, then override with navigation args
    final persisted = await store.load();
    path.value = persisted;

    final args = Get.arguments;
    if (args is Map<String, dynamic>) {
      path.value = ChoicePath(
        board: args['board'] as String? ?? path.value.board,
        standard: args['standard'] as String? ?? path.value.standard,
        subject: args['subject'] as String? ?? path.value.subject,
        lesson: args['lesson'] as String? ?? path.value.lesson,
      );
    }
    await _load();
  }

  Future<void> _load() async {
    // isLoading.value = true;
    final steps = <TagGroup>[];
    final p = path.value;

    // Fetch options for each step
    final boards = await repo.fetchBoards();
    steps.add(TagGroup(id: 'board', title: 'Board Selection', options: boards));
    // Validate persisted/arg values against fetched options:
    String? safeBoard = boards.any((e) => e.id == p.board) ? p.board : null;

    List<TagOption> stds = const [];
    if (safeBoard != null) {
      stds = await repo.fetchStandards(safeBoard);
      steps.add(TagGroup(id: 'standard', title: 'Standard', options: stds));
    }
    String? safeStandard = stds.any((e) => e.id == p.standard) ? p.standard : null;

    List<TagOption> subs = const [];
    if (safeBoard != null && safeStandard != null) {
      subs = await repo.fetchSubjects(safeBoard, safeStandard);
      steps.add(TagGroup(id: 'subject', title: 'Subject', options: subs));
    }
    String? safeSubject = subs.any((e) => e.id == p.subject) ? p.subject : null;

    List<TagOption> less = const [];
    if (safeBoard != null && safeStandard != null && safeSubject != null) {
      less = await repo.fetchLessons(safeBoard, safeStandard, safeSubject);
      steps.add(TagGroup(id: 'lesson', title: 'Lesson', options: less));
    }
    String? safeLesson = less.any((e) => e.id == p.lesson) ? p.lesson : null;

    // If validation cleared some values, write back the safe path and persist
    final safePath = ChoicePath(
      board: safeBoard,
      standard: safeStandard,
      subject: safeSubject,
      lesson: safeLesson,
    );
    path.value = safePath;
    groups.value = steps;
    await store.save(path.value);
    isLoading.value = false;
  }

  // Select a tag and advance to next step.
  void select(TagGroup group, TagOption option) {
    final current = path.value;
    switch (group.id) {
      case 'board':
        // Selecting a higher level clears all lower selections
        path.value = ChoicePath(board: option.id);
        break;
      case 'standard':
        path.value = ChoicePath(
          board: current.board,
          standard: option.id,
        );
        break;
      case 'subject':
        path.value = ChoicePath(
          board: current.board,
          standard: current.standard,
          subject: option.id,
        );
        break;
      case 'lesson':
        path.value = ChoicePath(
          board: current.board,
          standard: current.standard,
          subject: current.subject,
          lesson: option.id,
        );
        break;
    }
    // Persist immediately and reload dependent groups
    store.save(path.value);
    _load();
  }

  void backStep() {
    final current = path.value;
    if (current.lesson != null) {
      path.value = ChoicePath(
        board: current.board,
        standard: current.standard,
        subject: current.subject,
      );
    } else if (current.subject != null) {
      path.value = ChoicePath(
        board: current.board,
        standard: current.standard,
      );
    } else if (current.standard != null) {
      path.value = ChoicePath(
        board: current.board,
      );
    } else if (current.board != null) {
      path.value = const ChoicePath();
    }
    store.save(path.value);
    _load();
  }

  bool get isComplete => path.value.lesson != null;
}
