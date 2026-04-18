import 'package:get/get.dart';

import '../core/repositories/auth_rep.dart';
import '../routes/app_route.dart';


class AuthController extends GetxController {
  final AuthRepository repository;

  AuthController(this.repository);

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }
  Future<void> login(String username, String password) async {
    try {
      isLoading.value = true;

      await repository.login(username, password);

      Get.offAllNamed(Routes.dashboard);
      Get.snackbar(
        "Success",
        "Login Successful",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    Get.offAllNamed(Routes.login);
    Get.snackbar(
      "Success",
      "Logged out successfully",
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}