import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StandardWidget extends StatelessWidget {
  final String title;

  const StandardWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {
            Get.toNamed("/choice", arguments: {
              'board': title,
            });
          },
          icon: Icon(Icons.play_arrow, color: Theme.of(context).primaryIconTheme.color),
          label: Text(title),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            textStyle: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
