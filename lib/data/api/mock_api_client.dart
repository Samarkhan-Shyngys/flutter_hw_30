import 'api_client.dart';

/// Mock-реализация [ApiClient] для тестов и debug-сборок.
class MockApiClient implements ApiClient {
  @override
  Future<String> getMessage() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return 'Hello from Mock API';
  }
}
