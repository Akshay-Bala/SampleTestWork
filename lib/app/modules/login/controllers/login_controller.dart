import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ufs_technologies_task/app/routes/app_pages.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();

  TextEditingController txtEmailController = TextEditingController();
  TextEditingController txtPassController = TextEditingController();

  var ispasswordhidden = true.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void login() {
    if (formKey.currentState!.validate()) {
      final email = txtEmailController.text;
      final password = txtPassController.text;
      if (email == 'test@gmail.com' && password == 'password123') {
        Get.snackbar(
          'Success',
          'Login successfull',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        txtEmailController.clear();
        txtPassController.clear();
        Get.offAllNamed(Routes.HOME);
      } else {
        Get.snackbar(
          "Invalid",
          "The Email or password is incorrect",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        txtEmailController.clear();
        txtPassController.clear();
      }
    }
  }
}
