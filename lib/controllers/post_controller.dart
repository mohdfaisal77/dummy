import 'package:get/get.dart';

import '../core/repositories/post_repo.dart';
import '../models/post_model.dart';

class PostController extends GetxController {
  final PostRepository repository;

  PostController(this.repository);

  var posts = <PostModel>[].obs;
  var isLoading = false.obs;
  var isMoreLoading = false.obs;

  int limit = 10;
  int skip = 0;

  @override
  void onInit() {

    super.onInit();
  }

  Future<void> fetchPosts({bool refresh = false}) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      if (refresh) {
        skip = 0;
        posts.clear();
      }

      final newPosts = await repository.getPosts(limit, skip);

      //  PREVENT DUPLICATES
      final uniquePosts = newPosts.where((newPost) =>
      !posts.any((p) => p.id == newPost.id)).toList();

      posts.addAll(uniquePosts);

      skip += limit;
    } catch (e) {
      print("ERROR: $e");
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMore() async {
    if (isMoreLoading.value) return; //  prevent multiple calls

    try {
      isMoreLoading.value = true;

      final newPosts = await repository.getPosts(limit, skip);

      //  prevent duplicates
      final uniquePosts = newPosts.where((newPost) =>
      !posts.any((p) => p.id == newPost.id)).toList();

      posts.addAll(uniquePosts);

      skip += limit;
    } finally {
      isMoreLoading.value = false;
    }
  }
}