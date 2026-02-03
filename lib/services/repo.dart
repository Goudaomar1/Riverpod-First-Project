import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/user_data.dart';

abstract class UserRepository {
  Future<List<UserData>> getAllUsers();
}

class UserRepositoryImpl implements UserRepository {

  @override
  Future<List<UserData>> getAllUsers() async {

    try {
      final response = await http.get(
         headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'User-Agent': 'Dart/Flutter HTTP Client',
      },
        Uri.parse('https://jsonplaceholder.typicode.com/todos'),
      ).timeout(const Duration(seconds: 100));

      if (response.statusCode != 200) {
        throw Exception('Server Error: ${response.statusCode}');
      }

      final decoded = json.decode(response.body);
      if (decoded is! List) {
        throw Exception('Unexpected response format: expected List');
      }

      final list = decoded
          .map((e) => UserData.fromJson(e as Map<String, dynamic>))
          .toList();

      return list;
    } catch (e) {
      throw Exception('Network or Parsing Error: $e');
    }
  }
}
