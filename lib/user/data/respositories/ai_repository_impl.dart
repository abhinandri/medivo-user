
import 'package:user_app/user/data/data_resources/ai_remote_data_source.dart';
import 'package:user_app/user/domain/repositories/ai_repository.dart';

class AiRepositoryImpl implements AiRepository {
  final AiRemoteDataSource _remoteDataSource;

  AiRepositoryImpl({
    required AiRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Map<String, dynamic>> sendMessage({
    required String message,
    required List<Map<String, String>> history,
  }) async {
    return await _remoteDataSource.sendMessage(
      message: message,
      history: history,
    );
  }
}
