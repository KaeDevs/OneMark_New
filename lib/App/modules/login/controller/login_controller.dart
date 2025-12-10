

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';


class LoginController extends GetxController{
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login(){
    final email = emailController.text.trim();
    final pass = passwordController.text.trim();

    if(email.isEmpty || pass.isEmpty){
      Get.snackbar("Error", "Email or Passwrod cant be empty", snackPosition: SnackPosition.BOTTOM);
      return;
    }

    Get.offAllNamed(AppRoutes.HOME);
  }

  @override
  void dispose() {
    
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

}