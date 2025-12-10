import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController(text: controller.name.value);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Obx(() => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
                controller: nameController..text = controller.name.value,
                onSubmitted: controller.setName,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Stats', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Text('Quizzes taken: ${controller.quizzesTaken.value}'),
                      Text('Average score: ${(controller.avgScore.value * 100).toStringAsFixed(1)}%'),
                      // Bookmarks count removed for now
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
