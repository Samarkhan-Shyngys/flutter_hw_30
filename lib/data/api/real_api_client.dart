import 'api_client.dart';

/// Реальная реализация [ApiClient] для release-сборок.
class RealApiClient implements ApiClient {
  // В реальном приложении здесь был бы http.Client и baseUrl.
  @override
  Future<String> getMessage() async {
    // Имитация сетевого запроса.
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return 'Hello from Real API';
  }
}
