/// Репозиторий для работы с сообщениями.
abstract class MessageRepository {
  Future<String> fetchMessage();
}
