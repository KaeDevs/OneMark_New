import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class ResultView extends StatelessWidget {
  const ResultView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    final int score = args['score'] ?? 0;
    final List<dynamic> questions = args['questions'] ?? const [];
    final List<int> selectedAnswers = (args['selectedAnswers'] as List?)?.cast<int>() ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Result'),
        actions: [
          IconButton(
            tooltip: 'Home',
            icon: const Icon(Icons.home_outlined),
            onPressed: () => Get.offAllNamed(AppRoutes.HOME),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Score: $score/${questions.length}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text('Correct: $score  |  Incorrect: ${questions.length - score}'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => Get.offAllNamed(AppRoutes.QUIZ, arguments: args['originalArgs'] ?? {}),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retake'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () => Get.offAllNamed(AppRoutes.HOME),
                      icon: const Icon(Icons.home_outlined),
                      label: const Text('Home'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: questions.length,
              itemBuilder: (context, index) {
                final q = questions[index] as Map<String, dynamic>;
                final int correct = q['correctIndex'] as int;
                final int selected = index < selectedAnswers.length ? selectedAnswers[index] : -1;

                Color tileColor(int optIndex) {
                  if (optIndex == correct) return Colors.green.withOpacity(0.15);
                  if (optIndex == selected) return Colors.red.withOpacity(0.15);
                  return Theme.of(context).cardColor;
                }

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q${index + 1}: ${q['prompt']}', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      ...List.generate((q['options'] as List).length, (optIndex) {
                        final isCorrect = optIndex == correct;
                        final isSelected = optIndex == selected;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            color: tileColor(optIndex),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: isCorrect ? Colors.green : isSelected ? Colors.red : Theme.of(context).dividerColor),
                          ),
                          child: ListTile(
                            title: Text((q['options'] as List)[optIndex].toString()),
                            trailing: isCorrect
                                ? const Icon(Icons.check_circle, color: Colors.green)
                                : isSelected
                                    ? const Icon(Icons.cancel, color: Colors.red)
                                    : null,
                          ),
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
