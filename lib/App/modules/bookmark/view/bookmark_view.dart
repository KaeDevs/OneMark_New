// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../bookmark/controller/bookmark_controller.dart';

// class BookmarkView extends GetView<BookmarkController> {
//   const BookmarkView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Bookmarks')),
//       body: Obx(() {
//         final items = controller.items;
//         if (items.isEmpty) {
//           return const Center(child: Text('No bookmarks yet'));
//         }
//         return ListView.separated(
//           itemCount: items.length,
//           separatorBuilder: (_, __) => const Divider(height: 1),
//           itemBuilder: (context, index) {
//             final item = items[index];
//             final title = item.prompt;
//             return ListTile(
//               title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
//               subtitle: Text(DateTime.fromMillisecondsSinceEpoch(item.timestamp).toLocal().toString()),
//               trailing: IconButton(
//                 icon: const Icon(Icons.delete_outline),
//                 tooltip: 'Remove',
//                 onPressed: () => controller.remove(item.id),
//               ),
//             );
//           },
//         );
//       }),
//     );
//   }
// }
