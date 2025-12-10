import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/home_app_bar.dart';
import '../../../routes/app_routes.dart' as routes;
import '../controller/choice_controller.dart';
import '../data/selection_models.dart';
import '../widgets/tag_chip.dart';

class ChoiceView extends GetView<ChoiceController> {
  const ChoiceView({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final p = controller.path.value;
        // If nothing selected, allow popping; otherwise step back
        final atRoot = p.board == null;
        if (atRoot) return true;
        controller.backStep();
        return false;
      },
      child: Scaffold(
      appBar: AppBar(
        title: const Text('Choose your path'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            final p = controller.path.value;
            final atRoot = p.board == null;
            if (atRoot) {
              Get.back();
              return;
            }
              Get.back();
            // controller.backStep();
          },
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final path = controller.path.value;
        String activeId = path.board == null
            ? 'board'
            : path.standard == null
                ? 'standard'
                : path.subject == null
                    ? 'subject'
                    : 'lesson';

        return Scrollbar(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Header with icon and guidance
              _header(context),
              const SizedBox(height: 16),
              ...controller.groups.map((g) => _sectionTile(context, g, path, activeId)),
              const SizedBox(height: 100), // bottom spacer for the fixed button
            ],
          ),
        );
      }),
      // Persistent action area
      bottomNavigationBar: Obx(() {
        final path = controller.path.value;
        final complete = controller.isComplete;
        return SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (complete)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => Get.toNamed(routes.AppRoutes.QUIZ, arguments: path.toQuery()),
                      icon: const Icon(Icons.check_rounded),
                      label: const Text('Start Quiz'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                TextButton(
                  onPressed: () => Get.back(),
                  child: const Text('Cancel'),
                )
              ],
            ),
          ),
        );
      }),
    ));
  }

  // Polished header similar to the references
  Widget _header(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.local_offer_outlined, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Please select your tags',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text('Select one option under each heading to continue.',
                    style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Group section using ExpansionTile to mimic list-with-chevron interaction
  Widget _sectionTile(BuildContext context, TagGroup group, ChoicePath path, String activeId) {
    String? selectedId;
    if (group.id == 'board') selectedId = path.board;
    if (group.id == 'standard') selectedId = path.standard;
    if (group.id == 'subject') selectedId = path.subject;
    if (group.id == 'lesson') selectedId = path.lesson;

    String? selectedLabel;
    if (selectedId != null) {
      final match = group.options.where((o) => o.id == selectedId);
      if (match.isNotEmpty) selectedLabel = match.first.label;
    }

    final initiallyExpanded = group.id == activeId;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Theme.of(context).colorScheme.surface,
      borderOnForeground: true,
      
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: BorderSide(color: Colors.grey.shade300, width: 1)),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          title: Text(group.title, style: Theme.of(context).textTheme.titleMedium),
          trailing: selectedLabel != null
              ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    selectedLabel,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                )
              : const Icon(Icons.chevron_right_rounded),
          children: [
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: group.options.map((o) {
                  final isSelected =
                      (group.id == 'board' && path.board == o.id) ||
                      (group.id == 'standard' && path.standard == o.id) ||
                      (group.id == 'subject' && path.subject == o.id) ||
                      (group.id == 'lesson' && path.lesson == o.id);
                  return TagChip(
                    label: o.label,
                    selected: isSelected,
                    onTap: () => controller.select(group, o),
                  );
                }).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
