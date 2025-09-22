import 'dart:convert';
import 'package:http/http.dart' as http;
import 'user_model.dart';

class ApiService {
  Future<UserModel> fetchUser() async {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/users/1"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return UserModel.fromJson(data);
    } else {
      throw Exception("Failed to load user");
    }
  }
}
