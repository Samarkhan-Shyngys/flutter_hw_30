import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:hw30/core/di/injection.dart';
import 'package:hw30/data/api/api_client.dart';
import 'package:hw30/data/api/mock_api_client.dart';
import 'package:hw30/data/repository/message_repository_impl.dart';
import 'package:hw30/domain/repository/message_repository.dart';
import 'package:hw30/domain/use_case/get_message_use_case.dart';
import 'package:hw30/ui/app.dart';

void main() {
  tearDown(() {
    getIt.reset();
  });

  testWidgets('App loads and counter increments', (WidgetTester tester) async {
    getIt.registerLazySingleton<ApiClient>(() => MockApiClient());
    getIt.registerLazySingleton<MessageRepository>(
      () => MessageRepositoryImpl(getIt<ApiClient>()),
    );
    getIt.registerLazySingleton<GetMessageUseCase>(
      () => GetMessageUseCase(getIt<MessageRepository>()),
    );

    await tester.pumpWidget(App(
      getMessageUseCase: getIt<GetMessageUseCase>(),
    ));

    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
