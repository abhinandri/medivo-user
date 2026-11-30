
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:user_app/user/data/data_resources/user_auth_remote_ds.dart';

class AiRemoteDataSource {
  final http.Client _client;
  final UserAuthRemoteDataSource _authDataSource;

  AiRemoteDataSource({
    required http.Client client,
    required UserAuthRemoteDataSource authDataSource,
  })  : _client = client,
        _authDataSource = authDataSource;

  static const String _baseUrl =
      'https://medivo-ai-backend.abhinandri864.workers.dev';

  Future<Map<String, dynamic>> sendMessage({
    required String message,
    required List<Map<String, String>> history,
  }) async {
    final idToken = await _authDataSource.getFirebaseIdToken();

    final response = await _client.post(
      Uri.parse('$_baseUrl/chat'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $idToken',
      },
      body: jsonEncode({
        'message': message,
        'history': history,
      }),
    );

    final responseData =
        jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode != 200 ||
        responseData['success'] != true) {
      throw Exception(
        responseData['message'] ?? 'AI request failed',
      );
    }

    return responseData;
  }
}
