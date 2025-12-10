import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/create_quiz_controller.dart';

class CreateQuizView extends GetView<CreateQuizController> {
  const CreateQuizView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Quiz'),
        actions: const [],
      ),
      body: Obx(() {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _metaCard(context),
            const SizedBox(height: 16),
            ...List.generate(controller.questions.length, (i) => _questionCard(context, i)),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: controller.addQuestion,
              icon: const Icon(Icons.add),
              label: const Text('Add Question'),
            ),
            const SizedBox(height: 24),
          ],
        );
      }),
    );
  }

  Widget _metaCard(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Quiz details', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder()),
              onChanged: (v) => controller.title.value = v,
              controller: controller.titleController,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
              maxLines: 3,
              onChanged: (v) => controller.description.value = v,
              controller: controller.descriptionController,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(labelText: 'Author (optional)', border: OutlineInputBorder()),
              onChanged: (v) => controller.author.value = v,
              controller: controller.authorController,
            ),
          ],
        ),
      ),
    );
  }

  Widget _questionCard(BuildContext context, int index) {
    final q = controller.questions[index];
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Question ${index + 1}', style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                IconButton(
                  onPressed: () => controller.removeQuestion(index),
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Remove question',
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(labelText: 'Prompt', border: OutlineInputBorder()),
              onChanged: (v) => controller.updatePrompt(index, v),
              controller: controller.getPromptController(index),
            ),
            const SizedBox(height: 12),
            Text('Options', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            ...List.generate(q.options.length, (optIdx) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: 'Option ${optIdx + 1}',
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (v) => controller.updateOption(index, optIdx, v),
                        controller: controller.getOptionController(index, optIdx),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text('Correct'),
                      selected: q.correctIndex == optIdx,
                      onSelected: (_) => controller.setCorrect(index, optIdx),
                    ),
                    IconButton(
                      tooltip: 'Remove option',
                      onPressed: () => controller.removeOption(index, optIdx),
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                  ],
                ),
              );
            }),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => controller.addOption(index),
                icon: const Icon(Icons.add),
                label: const Text('Add option'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Import/Share disabled for MVP
}
