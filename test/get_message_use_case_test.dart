import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:hw30/core/di/injection.dart';
import 'package:hw30/data/api/api_client.dart';
import 'package:hw30/data/repository/message_repository_impl.dart';
import 'package:hw30/domain/repository/message_repository.dart';
import 'package:hw30/domain/use_case/get_message_use_case.dart';

/// Mock [ApiClient] для подмены через get_it в тестах.
class TestApiClient implements ApiClient {
  @override
  Future<String> getMessage() async => 'Test message from mock';
}

void main() {
  tearDown(() {
    getIt.reset();
  });

  test('GetMessageUseCase возвращает сообщение из подменённого ApiClient', () async {
    getIt.registerLazySingleton<ApiClient>(() => TestApiClient());
    getIt.registerLazySingleton<MessageRepository>(
      () => MessageRepositoryImpl(getIt<ApiClient>()),
    );
    getIt.registerLazySingleton<GetMessageUseCase>(
      () => GetMessageUseCase(getIt<MessageRepository>()),
    );

    final useCase = getIt<GetMessageUseCase>();
    final message = await useCase();

    expect(message, 'Test message from mock');
  });
}
