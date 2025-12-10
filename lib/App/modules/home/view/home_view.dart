import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/home_controller.dart';
import 'tabs/home_tab.dart';
import '../../profile/view/profile_view.dart';

class HomeView extends GetView<HomeController> {
  HomeView({super.key});
  final tabs = [HomeTab(), const ProfileView()];
  @override
  Widget build(BuildContext context) {
    return Obx(() => SafeArea(
          child: Scaffold(
            backgroundColor: Theme.of(context).canvasColor,
            body: tabs[controller.currentIndex.value],
            bottomNavigationBar: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: Container(
                height: MediaQuery.sizeOf(context).height * 0.12,
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(50),
                      blurRadius: 10,
                      offset: Offset(0, -2),
                    )
                  ],
                ),
                child: BottomNavigationBar(
                  currentIndex: controller.currentIndex.value,
                  onTap: controller.changeTab,
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  selectedItemColor: Theme.of(context).colorScheme.primary,
                  unselectedItemColor: Theme.of(context).unselectedWidgetColor,
                  showUnselectedLabels: true,
                  selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
                  type: BottomNavigationBarType.fixed,
                  elevation: 8,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person_outline),
                      label: 'Profile',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
