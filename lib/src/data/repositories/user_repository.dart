import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class UserRepository {
  static const _baseUrl = 'https://randomuser.me/api/';

  Future<List<UserModel>> fetchUsers({int count = 20}) async {
    final uri = Uri.parse('$_baseUrl?results=$count');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load users');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final results = body['results'] as List<dynamic>;

    return results
        .cast<Map<String, dynamic>>()
        .map((json) => UserModel.fromJson(json))
        .toList();
  }
}
