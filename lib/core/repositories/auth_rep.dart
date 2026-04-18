import '../../core/network/api_client.dart';
import '../../models/user_model.dart';

class AuthRepository {
  final ApiClient apiClient;

  AuthRepository(this.apiClient);

  Future<UserModel> login(String username, String password) async {
    final response = await apiClient.post(
      "https://dummyjson.com/auth/login",
      {
        "username": username,
        "password": password,
      },
    );

    return UserModel.fromJson(response);
  }
}