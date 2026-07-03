// lib/services/api_service.dart
//
// ApiService is responsible for all communication with the
// JSONPlaceholder Users API. It sends the GET request, checks the
// status code, decodes the JSON body, and converts it into a list
// of UserModel objects.

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  // Chosen API endpoint (JSONPlaceholder Users API)
  static const String usersUrl =
      'https://jsonplaceholder.typicode.com/users';

  /// Use this instead when you want to intentionally trigger an
  /// error for Part F / Part G (error handling testing). Swap the
  /// call in fetchUsers() to hit this URL to prove the app does
  /// not crash on a bad endpoint.
  static const String brokenUrl =
      'https://jsonplaceholder.typicode.com/wrong-endpoint';

  Future<List<UserModel>> fetchUsers({bool simulateError = false}) async {
    final url = Uri.parse(simulateError ? brokenUrl : usersUrl);

    final response = await http.get(url);

    if (response.statusCode != 200) {
      // Any non-200 status is treated as a failure so the UI can
      // show a friendly error message instead of crashing.
      throw Exception('Failed to load users (status ${response.statusCode})');
    }

    final List<dynamic> data = jsonDecode(response.body);

    return data
        .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
