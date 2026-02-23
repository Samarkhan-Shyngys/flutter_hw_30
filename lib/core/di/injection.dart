import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/api/api_client.dart';
import '../../data/api/mock_api_client.dart';
import '../../data/api/real_api_client.dart';
import '../../data/repository/message_repository_impl.dart';
import '../../domain/repository/message_repository.dart';
import '../../domain/use_case/get_message_use_case.dart';

final GetIt getIt = GetIt.instance;

/// Регистрирует зависимости. [useMock] — true для debug, false для release.
void setupDependencies({required bool useMock}) {
  getIt
    ..registerLazySingleton<ApiClient>(
      () => useMock ? MockApiClient() : RealApiClient(),
    )
    ..registerLazySingleton<MessageRepository>(
      () => MessageRepositoryImpl(getIt<ApiClient>()),
    )
    ..registerLazySingleton<GetMessageUseCase>(
      () => GetMessageUseCase(getIt<MessageRepository>()),
    );
}

/// Асинхронная инициализация сервисов перед [runApp].
/// Например: SharedPreferences, Firebase, аналитика.
Future<void> initApp() async {
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);
  // При необходимости: await Firebase.initializeApp();
}
