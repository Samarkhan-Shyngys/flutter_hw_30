import 'package:flutter/material.dart';

import '../domain/use_case/get_message_use_case.dart';
import 'home_page.dart';

/// Корневой виджет приложения. Получает [GetMessageUseCase] через конструктор (из get_it).
class App extends StatelessWidget {
  const App({super.key, required this.getMessageUseCase});

  final GetMessageUseCase getMessageUseCase;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(
        title: 'Flutter Demo Home Page',
        getMessageUseCase: getMessageUseCase,
      ),
    );
  }
}
