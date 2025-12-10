import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/lesson_controller.dart';

class LessonView extends StatelessWidget {
  LessonView({super.key});

  final Map<String, dynamic> args = Get.arguments as Map<String, dynamic>;
  late final String board = args['board'];
  late final String standard = args['standard'];
  late final String subject = args['subject'];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LessonController(
      board: board,
      standard: standard,
      subject: subject,
    ));

    return Scaffold(
      appBar: AppBar(title: Text("$subject Lessons")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const SizedBox(height: 8),

            // ✅ Lessons List
            ...controller.lessons.map((lesson) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed('/quiz', arguments: {
                      'board': board,
                      'standard': standard,
                      'subject': subject,
                      'lesson': lesson,
                    });
                  },
                  child: Text(lesson),
                ),
              );
            }).toList(),
          ],
        );
      }),
    );
  }
}
