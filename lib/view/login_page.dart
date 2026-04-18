import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_styles.dart';

class LoginPage extends StatelessWidget {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gradientStart,
              AppColors.gradientEnd,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: AppStyles.cardPadding,
              child: Container(
                padding: AppStyles.cardPadding,
                decoration: BoxDecoration(
                  color: AppColors.glassColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Welcome Back", style: AppStyles.heading.copyWith(fontSize: 26)),
                    SizedBox(height: 8),
                    Text("Login to continue", style: AppStyles.subHeading),


                    SizedBox(height: 30),

                    //  Username (NO Obx)
                    _buildTextField(
                      controller: usernameController,
                      hint: "Username",
                      icon: Icons.person,
                    ),

                    SizedBox(height: 15),

                    //  Password (WITH Obx)
                    _buildPasswordField(),

                    SizedBox(height: 25),

                    //  Login Button (Obx needed)
                    Obx(() => controller.isLoading.value
                        ? CircularProgressIndicator(color: Colors.white)
                        : GestureDetector(
                      onTap: () {
                        controller.login(
                          usernameController.text.trim(),
                          passwordController.text.trim(),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.buttonStart,
                              AppColors.buttonEnd

                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            "LOGIN",
                              style: AppStyles.buttonText
                          ),
                        ),
                      ),
                    )),

                    SizedBox(height: 30),


                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // NORMAL FIELD (NO Obx)
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      cursorColor: AppColors.white,
      controller: controller,
      style: TextStyle(color: AppColors.white,),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: AppColors.white),
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.white60),
        filled: true,
        // focusColor: Colors.white,
        fillColor: AppColors.white.withOpacity(0.08),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildPasswordField() {
    final authController = Get.find<AuthController>();

    return Obx(() => TextField(
      cursorColor: AppColors.white,
      controller: passwordController,
      obscureText: authController.isPasswordHidden.value,
      style: TextStyle(color: AppColors.white),
      decoration: InputDecoration(

        prefixIcon: Icon(Icons.lock, color: AppColors.white),
        hintText: "Password",
        hintStyle: TextStyle(color: AppColors.white60),
        filled: true,
        fillColor: AppColors.white.withOpacity(0.08),
        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),

        // 👁️ Eye icon
        suffixIcon: IconButton(
          icon: Icon(
            authController.isPasswordHidden.value
                ? Icons.visibility_off
                : Icons.visibility,
            color: AppColors.white,
          ),
          onPressed: authController.togglePasswordVisibility,
        ),
      ),
    ));
  }

}
