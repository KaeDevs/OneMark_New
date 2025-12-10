import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:share_plus/share_plus.dart';

import '../modules/FeedBack/feedback_diaog.dart';
import '../utils/font_styles.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final String appShareUrl;

  const HomeAppBar({
    super.key,
    required this.title,
    this.showBack = false,
    this.appShareUrl = 'https://example.com/onemarks', 
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppBar(
      titleSpacing: 0,
      centerTitle: true,
      elevation: 0,
      // backgroundColor: colorScheme.surface,
      
      scrolledUnderElevation: 0,
     
      leading: showBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Get.back(),
              tooltip: 'Back',
            )
          : null,
      title: Text(
        "One Marks",
        style: FontStyles.heading,
      ),
      actions: [
        // IconButton(
        //   icon: const Icon(Icons.share_rounded),
        //   tooltip: 'Share App',
        //   onPressed: () => _shareApp(context),
        // ),
        PopupMenuButton<_MenuAction>(
          tooltip: 'More',
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: _MenuAction.share,
              child: ListTile(
                leading: Icon(Icons.share_rounded),
                title: Text('Share App'),
                contentPadding: EdgeInsets.zero,
                dense: true,
              ),
            ),
            const PopupMenuItem(
              value: _MenuAction.about,
              child: ListTile(
                leading: Icon(Icons.info_outline_rounded),
                title: Text('About'),
                contentPadding: EdgeInsets.zero,
                dense: true,
              ),
            ),
            const PopupMenuItem(
              value: _MenuAction.feedback,
              child: ListTile(
                leading: Icon(Icons.feedback_outlined),
                title: Text('Feedback'),
                contentPadding: EdgeInsets.zero,
                dense: true,
              ),
            ),
          ],
          onSelected: (action) {
            switch (action) {
              case _MenuAction.share:
                _shareApp(context);
                break;
              case _MenuAction.about:
                _openAbout(context);
                break;
              case _MenuAction.feedback:
                _openFeedback(context);
                break;
            }
          },
        ),
      ],
    );
  }

  void _shareApp(BuildContext context) {
    try {
      Share.share('Check out OneMarks: $appShareUrl');
    } catch (_) {
      _showSnack(context, 'Sharing not available right now');
    }
  }

  void _openAbout(BuildContext context) {
    // Placeholder: navigate if route exists, else show snackbar
    const routeName = '/about';
    try {
      Get.toNamed(routeName);
    } catch (_) {
      // _showSnack(context, 'About page coming soon');
    }
  }

  void _openFeedback(BuildContext context) {
    // Placeholder: navigate if route exists, else show snackbar
    FeedbackDialog.show(context);
    
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

enum _MenuAction { share, about, feedback }
