import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_styles.dart';

void showLogoutDialog(AuthController authController) {
  Get.dialog(
    Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: AppStyles.cardPadding,
        decoration: BoxDecoration(
          color: AppColors.glassColor,
          borderRadius: AppStyles.cardRadius,
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.danger.withOpacity(0.2),
              ),
              child: Icon(Icons.logout,
                  color: AppColors.danger, size: 28),
            ),

            SizedBox(height: 15),

            // Title
            Text("Are you sure?", style: AppStyles.heading),

            SizedBox(height: 8),

            //  Subtitle
            Text(
              "Do you want to logout?",
              style: AppStyles.subHeading,
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            Row(
              children: [
                // Cancel
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.borderColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppStyles.buttonRadius,
                      ),
                    ),
                    onPressed: () => Get.back(),
                    child: Text("Cancel",
                        style: AppStyles.subHeading),
                  ),
                ),

                SizedBox(width: 10),

                // Yes
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                      authController.logout();
                    },
                    child: Container(
                      padding:
                      EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.buttonStart,
                            AppColors.buttonEnd,
                          ],
                        ),
                        borderRadius: AppStyles.buttonRadius,
                      ),
                      child: Center(
                        child: Text("Yes",
                            style: AppStyles.buttonText),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}