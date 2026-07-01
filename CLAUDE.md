# Frontend — kr1sal-s-schedule

Flutter приложение для управления задачами. Clean Architecture + BLoC.

## Архитектура

```
lib/
├── core/
│   ├── di/injector.dart          # GetIt — регистрация зависимостей
│   ├── network/dio_client.dart   # Dio HTTP клиент
│   └── router/app_router.dart    # GoRouter навигация
└── features/<feature>/
    ├── data/
    │   ├── datasources/          # local (Hive) и remote (Dio) источники
    │   ├── models/               # JSON-сериализуемые модели API
    │   └── repositories/         # реализации репозиториев
    ├── domain/
    │   ├── entities/             # бизнес-сущности (без сериализации)
    │   ├── repositories/         # абстрактные интерфейсы
    │   └── usecases/             # один use case = один файл
    └── presentation/
        ├── bloc/                 # BLoC: events, states, bloc
        ├── pages/                # экраны
        └── widgets/              # переиспользуемые виджеты
```

**Правило слоёв:** presentation → domain → data. Прямые импорты только вниз по стеку.

## Соглашения по коду

- Новая фича → новая папка `lib/features/<name>/` с теми же четырьмя слоями
- BLoC events и states — sealed classes
- Все сущности наследуют `Equatable`; states тоже
- Кэш на Hive, сеть через `DioClient` — не использовать `http` напрямую
- DI через GetIt; регистрировать зависимости в `injector.dart`
- Один use case на файл; возвращать `Either<Failure, T>` если добавить `dartz`

## Команды разработки

```bash
flutter pub get          # установить зависимости
flutter run              # запустить на устройстве/эмуляторе
flutter analyze          # статический анализ (должен быть чистым)
flutter test             # unit + widget тесты
flutter test --coverage  # с покрытием
```

## Сборка для деплоя

```bash
flutter build web --release
# Артефакт: build/web/ — монтируется в Caddy контейнер
```

## Ветвление (Git Flow)

| Ветка | Назначение |
|-------|-----------|
| `main` | Продакшн, только через PR |
| `develop` | Интеграция фич |
| `feature/<name>` | Новая функциональность |
| `fix/<name>` | Баг-фиксы |
| `chore/<name>` | Инфраструктура, зависимости |

**PR rules:** ветки `feature/*` и `fix/*` → в `develop`; `develop` → в `main` через релизный PR.

## Pipeline поддержки

| Шаг | Действие |
|-----|---------|
| **1. Обнаружение бага** | Завести GitHub Issue с тегом `bug` |
| **2. Воспроизведение** | Указать версию Flutter, платформу, шаги |
| **3. Фикс** | Ветка `fix/<issue-number>-short-desc` |
| **4. Тест** | `flutter test` должен пройти; добавить регрессионный тест |
| **5. PR** | Ссылка на Issue, скриншот если UI |
| **6. Деплой** | Merge в `develop` → CI → merge в `main` → деплой |

## Дорожная карта

### v0.1 — MVP (текущее состояние)
- [x] CRUD задач
- [x] Статусы: NEW → IN_PROGRESS → DONE / CANCELLED
- [x] Локальный кэш (Hive)
- [x] REST интеграция с бэкендом

### v0.2 — Аутентификация
- [ ] Экраны логина / регистрации
- [ ] JWT хранение (flutter_secure_storage)
- [ ] Автоматическое обновление токена

### v0.3 — UX
- [ ] Фильтрация и поиск по задачам
- [ ] Сортировка (дата, статус, приоритет)
- [ ] Pull-to-refresh и оптимистичные обновления
- [ ] Тёмная тема

### v0.4 — Уведомления и дедлайны
- [ ] Дата дедлайна на задаче
- [ ] Локальные push-уведомления (flutter_local_notifications)

### v1.0 — Стабильный релиз
- [ ] Полное покрытие тестами (>80%)
- [ ] Обработка ошибок сети с retry
- [ ] Офлайн-режим (Hive как источник истины)
