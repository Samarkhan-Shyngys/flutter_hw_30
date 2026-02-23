import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'core/di/injection.dart';
import 'domain/use_case/get_message_use_case.dart';
import 'ui/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Регистрация зависимостей: Mock в debug, Real в release.
  setupDependencies(useMock: kDebugMode);

  // Асинхронная инициализация перед runApp (SharedPreferences, Firebase и т.д.).
  await initApp();

  runApp(App(
    getMessageUseCase: getIt<GetMessageUseCase>(),
  ));
}
