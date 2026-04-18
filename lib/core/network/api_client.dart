import 'dart:convert';
import 'package:http/http.dart' as http;
import '../errors/exceptions.dart';

class ApiClient {
  final http.Client client;

  ApiClient(this.client);

  Future<dynamic> post(String url, Map<String, dynamic> body) async {
    final response = await client.post(
      Uri.parse(url),
      body: jsonEncode(body),
      headers: {"Content-Type": "application/json"},
    );

    return _processResponse(response);
  }

  Future<dynamic> get(String url) async {
    final response = await client.get(
      Uri.parse(url.trim()),
      headers: {
        "Content-Type": "application/json",
      },
    );

    print("STATUS CODE: ${response.statusCode}");
    print("BODY: ${response.body}");

    return _processResponse(response);
  }

  dynamic _processResponse(http.Response response) {
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw ServerException("Server Error: ${response.statusCode}");
    }
  }
}