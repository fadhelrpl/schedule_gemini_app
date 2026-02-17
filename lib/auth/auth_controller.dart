import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lite_storage/lite_storage.dart';

class AuthController extends GetxController {
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool isPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;
  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1)); 

    final username = usernameController.text.trim();
    final password = passwordController.text;

    final storedUser = LiteStorage.read('user_$username');

    if (storedUser != null && storedUser['password'] == password) {
      LiteStorage.write('is_logged_in', true);
      LiteStorage.write('username', username);
      Get.offAllNamed('/home');
    } else {
      Get.snackbar(
        'Login Failed',
        'Invalid username or password',
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    }
    isLoading.value = false;
  }

  Future<void> register() async {
    if (!registerFormKey.currentState!.validate()) return;

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1)); 

    final username = usernameController.text.trim();
    final password = passwordController.text;

    final existingUser = LiteStorage.read('user_$username');
    if (existingUser != null) {
      isLoading.value = false;
      Get.snackbar('Error', 'Username already exists');
      return;
    }

    final userMap = {
      'username': username,
      'password': password,
      'createdAt': DateTime.now().toIso8601String(),
    };
    LiteStorage.write('user_$username', userMap);

    LiteStorage.write('is_logged_in', true);
    LiteStorage.write('username', username);

    isLoading.value = false;
    Get.offAllNamed('/home');
    Get.snackbar('Success', 'Account created successfully!');
  }

  String? validateUsername(String? value) {
    if (value == null || value.trim().isEmpty) return 'Username is required';
    if (value.length < 3) return 'Username must be at least 3 characters';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }
}
