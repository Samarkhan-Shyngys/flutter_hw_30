import '../repository/message_repository.dart';

/// Use case: получить сообщение для отображения в UI.
class GetMessageUseCase {
  GetMessageUseCase(this._repository);

  final MessageRepository _repository;

  Future<String> call() => _repository.fetchMessage();
}
