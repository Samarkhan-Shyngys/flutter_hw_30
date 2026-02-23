# hw30

Учебный Flutter-проект с внедрением зависимостей через get_it, слоями ApiClient → Repository → UseCase и переключением Mock/Real по типу сборки.

## Что внутри

- **get_it** — все зависимости (ApiClient, Repository, UseCase) регистрируются в контейнере и передаются в UI через конструктор, без прямого доступа к get_it из виджетов.
- **Две реализации API**: Mock (для debug) и Real (для release). Выбор по флагу `kDebugMode` в `main.dart`.
- **Асинхронный старт**: перед `runApp` вызывается `initApp()` — там инициализируются SharedPreferences (и при желании Firebase и т.п.).
- **Тесты**: unit-тест UseCase с подменой ApiClient через get_it и виджет-тест, где в get_it подставляются моки.

## Как запустить

```bash
flutter pub get
flutter run
```

В debug-сборке с бэкендом общается Mock API, в release — Real (сейчас оба просто возвращают строку, реальный HTTP при желании можно добавить в `RealApiClient`).

## Запуск тестов

```bash
flutter test
```

## Структура проекта

- `lib/core/di/injection.dart` — настройка get_it, регистрация ApiClient/Repository/UseCase и вызов `initApp`.
- `lib/data/api/` — абстрактный ApiClient, MockApiClient и RealApiClient.
- `lib/data/repository/` — реализация MessageRepository через ApiClient.
- `lib/domain/` — контракт репозитория и GetMessageUseCase.
- `lib/ui/` — App и HomePage; UseCase получают через конструктор из main.

На экране — счётчик и кнопка загрузки сообщения (по нажатию вызывается UseCase и показывается ответ от выбранного ApiClient).
