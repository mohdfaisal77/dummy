import '../../core/network/api_client.dart';
import '../../models/post_model.dart';


class PostRepository {
  final ApiClient apiClient;

  PostRepository(this.apiClient);

  Future<List<PostModel>> getPosts(int limit, int skip) async {
    final response = await apiClient.get(
      "https://jsonplaceholder.typicode.com/posts?_limit=$limit&_start=$skip",
    );

    print("RAW RESPONSE: $response");

    if (response is List) {
      return response.map((e) => PostModel.fromJson(e)).toList();
    } else {
      throw Exception("Invalid response format");
    }
  }
}