import 'package:dummy/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/post_controller.dart';
import '../controllers/auth_controller.dart';
import '../core/constants/app_styles.dart';
import '../routes/app_route.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/logout_dialog.dart';
import '../widgets/post_card_widget.dart';


class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final controller = Get.find<PostController>();
  final authController = Get.find<AuthController>();

  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    controller.fetchPosts();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 100) {
        controller.loadMore();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,

      //  Gradient Background
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              //  Custom AppBar
              CustomAppBar(
                title: "Dashboard",
                actions: [
                  IconButton(
                    onPressed: () {
                      showLogoutDialog(authController);
                    },
                    icon: Icon(Icons.logout, color: AppColors.white),
                  ),
                ],
              ),

              //  Content
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value &&
                      controller.posts.isEmpty) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.white,
                      ),
                    );
                  }

                  if (controller.posts.isEmpty) {
                    return Center(
                      child: Text(
                          "No Data Found",
                          style: AppStyles.subHeading
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () =>
                        controller.fetchPosts(refresh: true),
                    child: ListView.builder(
                      controller: scrollController,
                      padding: AppStyles.screenPadding,
                      itemCount: controller.posts.length + 1,
                      itemBuilder: (context, index) {
                        if (index < controller.posts.length) {
                          final post = controller.posts[index];

                          return PostCard(post: post);
                        } else {
                          return Obx(() =>
                          controller.isMoreLoading.value
                              ? Padding(
                            padding: AppStyles.screenPadding,
                            child: Center(
                              child:
                              CircularProgressIndicator(
                                color: AppColors.white,
                              ),
                            ),
                          )
                              : SizedBox());
                        }
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}