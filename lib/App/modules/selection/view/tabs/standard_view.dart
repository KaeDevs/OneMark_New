import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../controller/standard_controller.dart';

class StandardView extends StatelessWidget {
  StandardView({super.key});

  final args = Get.arguments;

  late final String board = (args is Map && args['board'] != null)
      ? args['board']
      : throw Exception("Missing 'board' in arguments for StandardView");

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StandardController(board));

    return Scaffold(
      appBar: AppBar(title: Text("Select Standard - $board")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 8),
            ...controller.standards.map((standard) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed('/select-subject', arguments: {
                      'board': board,
                      'standard': standard,
                    });
                  },
                  child: Text(standard),
                ),
              );
            }).toList(),
          ],
        );
      }),
    );
  }
}
