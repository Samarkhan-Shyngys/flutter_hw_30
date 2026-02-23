import 'package:flutter/material.dart';

import '../domain/use_case/get_message_use_case.dart';

/// Главная страница. Зависимости получает через конструктор (из get_it в main).
class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.title,
    required this.getMessageUseCase,
  });

  final String title;
  final GetMessageUseCase getMessageUseCase;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;
  String _message = '';
  bool _loading = false;

  Future<void> _loadMessage() async {
    setState(() => _loading = true);
    try {
      final msg = await widget.getMessageUseCase();
      if (mounted) setState(() => _message = msg);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _incrementCounter() {
    setState(() => _counter++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            if (_message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  _message,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            if (_loading) const CircularProgressIndicator(),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'load',
            onPressed: _loading ? null : _loadMessage,
            tooltip: 'Load message',
            child: const Icon(Icons.download),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
