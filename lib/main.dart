import 'package:dummy/routes/app_route.dart';
import 'package:dummy/view/dashboard_page.dart';
import 'package:dummy/view/detail_page.dart';
import 'package:dummy/view/login_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/network/api_client.dart';
import 'core/repositories/auth_rep.dart';
import 'core/repositories/post_repo.dart';
import 'controllers/auth_controller.dart';
import 'controllers/post_controller.dart';
import 'package:http/http.dart' as http;

void main() {
  final apiClient = ApiClient(http.Client());

  Get.put(AuthController(AuthRepository(apiClient)));
  Get.put(PostController(PostRepository(apiClient)));

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.login,
      getPages: [
        GetPage(name: Routes.login, page: () => LoginPage()),
        GetPage(name: Routes.dashboard, page: () => DashboardPage()),
        GetPage(name: Routes.detail, page: () => DetailPage()),
      ],
    );
  }
}