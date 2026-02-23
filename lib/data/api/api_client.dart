/// Абстрактный API-клиент для получения данных.
abstract class ApiClient {
  /// Возвращает сообщение с бэкенда (или заглушки).
  Future<String> getMessage();
}
