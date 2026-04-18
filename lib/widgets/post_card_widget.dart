import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_styles.dart';
import '../models/post_model.dart';
import '../routes/app_route.dart';

class PostCard extends StatelessWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.detail, arguments: post);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: AppStyles.screenPadding,
        decoration: BoxDecoration(
          color: AppColors.glassColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  Title
            Text(
              post.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.heading.copyWith(fontSize: 16),
            ),

            const SizedBox(height: 8),

            //  ID badge
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "ID: ${post.id}",
                style: AppStyles.smallText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}