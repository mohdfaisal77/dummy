import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_styles.dart';
import '../models/post_model.dart';
import '../widgets/custom_app_bar.dart';

class DetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final PostModel post = Get.arguments;

    return Scaffold(
      backgroundColor: Colors.transparent,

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
        child: SafeArea(
          child: Column(
            children: [
              //  Custom AppBar
              CustomAppBar(
                title: "Post Detail",
                showBack: true,
              ),

              //  Content
              Expanded(
                child: SingleChildScrollView(
                  padding: AppStyles.screenPadding,
                  child: Container(
                    padding: AppStyles.cardPadding,
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.white.withOpacity(0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //  Title
                        Text(
                          post.title,
                          style:AppStyles.heading
                        ),

                        SizedBox(height: 15),

                        //  Body
                        Text(
                          post.body,
                          style: AppStyles.subHeading.copyWith(height: 1.5),
                        ),

                        SizedBox(height: 20),

                        // ID Badge
                        Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Post ID: ${post.id}",
                              style: AppStyles.smallText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}