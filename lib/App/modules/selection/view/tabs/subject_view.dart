import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/subject_controller.dart';

class SubjectView extends StatelessWidget {
  final args = Get.arguments as Map<String, dynamic>;
  late final String board = args['board'];
  late final String standard = args['standard'];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      SubjectController(board: board, standard: standard),
    );

    return Scaffold(
      appBar: AppBar(title: Text("Subjects - $standard ($board)")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
              const SizedBox(height: 8),

            const SizedBox(height: 16),

            // Subject buttons
            ...controller.subjects.map((subject) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed('/select-lesson', arguments: {
                      'board': board,
                      'standard': standard,
                      'subject': subject,
                    });
                  },
                  child: Text(subject),
                ),
              );
            }).toList(),
          ],
        );
      }),
    );
  }
}
