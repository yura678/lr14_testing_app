# LR14 — Тестування

Застосунок зі списком задач (Tasks) із повним набором тестів: unit,
widget, mock та integration.

## Що тестується

**Обов'язкова частина:**
- `Validators` (`validateTitle`, `validateEmail`, `isTaskOverdue`) — unit-тести.
- `TaskProvider` (`ChangeNotifier`: add / remove / toggle / filter) — unit-тести.
- `HomeScreen` — widget-тести (порожній стан, додавання, toggle-закреслення).

**Самостійне виконання:**
- Тести з mock-об'єктами (`mockito` + `build_runner`) для `TaskRepository`.
- Інтеграційний тест повного сценарію: додати → виконати → видалити.

## Структура

```
lib/
├── main.dart
├── models/task.dart                модель задачі
├── utils/validators.dart           чисті функції-валідатори
├── providers/task_provider.dart    стан (ChangeNotifier)
├── services/task_repository.dart   абстракція + реалізація в пам'яті
└── screens/home_screen.dart        UI списку задач

test/
├── unit/
│   ├── validators_test.dart
│   ├── task_provider_test.dart
│   └── task_repository_test.dart   (+ task_repository_test.mocks.dart)
└── widget/
    └── home_screen_test.dart
integration_test/
└── app_test.dart                   наскрізний сценарій
```

## Залежності

- `provider: ^6.1.2`
- `mockito: ^5.4.4` (dev) + `build_runner: ^2.4.13` (dev)
- `integration_test` (SDK, dev)

## Запуск тестів

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # згенерувати моки
flutter test                                               # unit + widget
flutter test integration_test/app_test.dart -d <device>    # інтеграційний
```

> Файл `task_repository_test.mocks.dart` генерується `build_runner` і не
> редагується вручну.

## Перевірка

```bash
flutter analyze   # No issues found!
flutter test      # All tests passed! (20 тестів)
```
