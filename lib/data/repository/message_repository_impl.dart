import '../../data/api/api_client.dart';
import '../../domain/repository/message_repository.dart';

/// Реализация [MessageRepository] через [ApiClient].
class MessageRepositoryImpl implements MessageRepository {
  MessageRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<String> fetchMessage() => _apiClient.getMessage();
}
