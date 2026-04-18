import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_styles.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final bool showBack;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBack = false,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppStyles.screenPadding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              //  Back Button
              if (showBack)
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(Icons.arrow_back, color: AppColors.white),
                ),

              if (showBack) const SizedBox(width: 5),

              //  Title
              Text(
                title,
                style: AppStyles.heading.copyWith(fontSize: 20),
              ),
            ],
          ),

          //  Actions (like logout)
          if (actions != null) Row(children: actions!),
        ],
      ),
    );
  }
}