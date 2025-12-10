// import 'dart:nativewrappers/_internal/vm/lib/internal_patch.dart';

import 'package:get/get.dart';
import 'package:onemarks/App/modules/about/about.dart';


import '../modules/home/binding/home_binding.dart';
import '../modules/home/view/home_view.dart';
import '../modules/login/binding/login_binding.dart';
import '../modules/login/view/login_view.dart';
import '../modules/quiz/binding/quiz_binding.dart';
import '../modules/quiz/view/quiz_view.dart';
import '../modules/result/view/result_view.dart';
import '../modules/profile/view/profile_view.dart';
import '../modules/profile/binding/profile_binding.dart';
import '../modules/selection/view/tabs/lesson_view.dart';
import '../modules/selection/view/tabs/standard_view.dart';
import '../modules/selection/view/tabs/subject_view.dart';
import '../modules/selection_choice/view/choice_view.dart';
import '../modules/selection_choice/binding/choice_binding.dart';
import '../modules/splash/binding/splash_binding.dart';
import '../modules/splash/view/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = AppRoutes.SPLASH;

  static final routes = [
    GetPage(name: AppRoutes.ABOUT, page: () => const AboutPage(),
    transition: Transition.fade,),
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
      transition: Transition.native, // or zoom, rightToLeft, etc.
      transitionDuration: Duration(milliseconds: 200),
    ),
    GetPage(
      name: AppRoutes.HOME, page: () => HomeView(), binding: HomeBinding(),
      transition: Transition.native, // or zoom, rightToLeft, etc.
      transitionDuration: Duration(milliseconds: 200),
    ),
    GetPage(
      name: AppRoutes.LOGIN, page: () => LoginView(), binding: LoginBinding(),
      transition: Transition.fade, // or zoom, rightToLeft, etc.
      transitionDuration: Duration(milliseconds: 200),
    ),
    // New Choice Page route
    GetPage(
      name: AppRoutes.CHOICE,
      page: () => const ChoiceView(),
      binding: ChoiceBinding(),
      transition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 200),
    ),
    GetPage(
      name: AppRoutes.SELECTSTANDARD, page: () => StandardView(), 
      // binding: LoginBinding(),
      transition: Transition.fade, // or zoom, rightToLeft, etc.
      transitionDuration: Duration(milliseconds: 200),
    ),
    GetPage(
      name: AppRoutes.SELECTSUBJECT, page: () => SubjectView(),
      //  binding: LoginBinding(),
      transition: Transition.fade, // or zoom, rightToLeft, etc.
      transitionDuration: Duration(milliseconds: 200),
    ),
    GetPage(
      name: AppRoutes.SELECTLESSON, page: () => LessonView(),
      //  binding: LoginBinding(),
      transition: Transition.fade, // or zoom, rightToLeft, etc.
      transitionDuration: Duration(milliseconds: 200),
    ),
    GetPage(
      name: AppRoutes.QUIZ, page: () => QuizView(),
       binding: quizBinding(),
      transition: Transition.leftToRight, // or zoom, rightToLeft, etc.
      transitionDuration: Duration(milliseconds: 100),
    ),
    GetPage(
      name: AppRoutes.RESULT,
      page: () => const ResultView(),
      transition: Transition.fade,
      transitionDuration: Duration(milliseconds: 200),
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
      transition: Transition.fade,
      transitionDuration: Duration(milliseconds: 200),
    ),
    // CREATE_QUIZ is not part of MVP; route intentionally disabled
  ];
}
