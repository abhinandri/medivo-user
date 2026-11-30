
abstract class AiRepository {
  Future<Map<String, dynamic>> sendMessage( {
    required String message,
    required List<Map<String, String>> history,
  });
}
