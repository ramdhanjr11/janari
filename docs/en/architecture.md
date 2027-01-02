# Architecture

Janari follows the official [Flutter app architecture guide](https://docs.flutter.dev/app-architecture): MVVM with a UI layer, a data layer, and a domain layer that is added only when needed. State is managed with [Bloc and Cubit](https://bloclibrary.dev): in this project, a cubit or bloc is the view model. The Flutter guide leaves the choice of state management [to each team](https://docs.flutter.dev/app-architecture/recommendations).

## Layers

| Component | Responsibility | May use | Must not |
|---|---|---|---|
| View | Draws the state and sends user events | Its own cubit or bloc | Hold business logic or call a repository |
| Cubit or bloc | Turns app data into immutable UI state | Repositories, use cases | Import Flutter, use `BuildContext`, or know another cubit or bloc |
| Use case (optional) | Combines repositories or holds logic shared by several cubits or blocs | Repositories | Hold UI state |
| Repository | Single source of truth for one type of data: caching, retries, mapping to domain models | Services | Know another repository |
| Service | Wraps one data source, such as a database, a platform API, or the speech model | The data source | Hold state |

Data flows one way: service → repository → cubit or bloc → view. The view answers by calling a cubit method or adding a bloc event.

## Folder structure

UI is grouped by feature, data is grouped by type, as in the official [case study](https://docs.flutter.dev/app-architecture/case-study).

```text
lib/
  main.dart                 one entry point for every environment
  config/                   AppConfig and dependency setup
  routing/                  go_router routes
  l10n/                     Indonesian and English strings
  utils/                    Result
  domain/
    models/                 immutable models
    use_cases/              only when needed
  data/
    repositories/<name>/    abstract class and its implementations
    services/               one class per data source
    models/                 storage or API models
  ui/
    core/
      themes/               prayer-time palettes and type
      ui/                   shared widgets
    <feature>/
      cubit/                <feature>_cubit.dart, <feature>_state.dart
      bloc/                 instead of cubit/ when events are needed
      widgets/              <feature>_screen.dart
        material/           Android view
        cupertino/          iOS view
test/                       mirrors lib/
testing/                    fakes and sample models
```

## One feature, two platforms

Android uses Material 3 and iOS uses Cupertino. Both views share one cubit or bloc, so a rule is written and tested once.

- `<feature>_screen.dart` creates the cubit or bloc with `BlocProvider` and picks the view for the platform. It uses `AdaptiveView`, the only place that checks the platform.
- Platform views contain layout only. If both need the same calculation, it belongs in the cubit or bloc.
- Do not force one layout on both platforms. Each follows its own section of the [design guidelines](design-guidelines.md).

## Packages

| Need | Package | Status |
|---|---|---|
| State and dependency injection | `flutter_bloc` | Chosen for this project |
| Event order in blocs | `bloc_concurrency` | Add with the first bloc |
| Tests and lints for blocs | `bloc_test`, `bloc_lint` | Chosen for this project, development only |
| Navigation | `go_router` | Recommended by the Flutter guide |
| Immutable models | `freezed` | Recommended by the Flutter guide |
| Logging | `logging` | By the Dart team; levels follow `LOG_LEVEL` |
| Translations | `flutter_localizations`, `intl` | Recommended by Flutter; run `flutter gen-l10n` after editing `lib/l10n/*.arb` |
| Lints | `flutter_lints` | Recommended by the Flutter guide |
| Material 3 and Cupertino widgets | `material_ui`, `cupertino_ui` | Chosen for this project |
| iOS icons | `cupertino_icons` | By the Flutter team |
| Native iOS 26 bars and controls | `adaptive_platform_ui` | Proposed, test on a real iPhone first |
| Local database | `drift`, `sqlite3` | Chosen: typed queries, streams for shared data, and tested migrations |
| Database encryption | SQLite3 Multiple Ciphers, through the `sqlite3` build hook | Chosen: `sqlcipher_flutter_libs` has reached its end of life, and this option needs no extra plugin |
| Encryption key | `flutter_secure_storage` | Chosen: keeps the key in Android Keystore and iOS Keychain |
| File locations | `path_provider`, `path` | By the Flutter and Dart teams |

Adding any other package needs a reason in the pull request. See [dependencies](code-guidelines.md#dependencies).

## State management

Start with a cubit. Choose a bloc only when at least one of these is true:

- Events arrive as a stream or need an order, such as recognized words, pauses, and hints.
- It matters which event caused a change, not only what the new state is.
- Events must be debounced, dropped, or restarted.

| Feature | Choice | Reason |
|---|---|---|
| Fasting, qada, tadarus, murajaah, settings | Cubit | Simple actions on stored data |
| Prayer-time theme | Cubit | One value that changes with the clock |
| Voice recitation | Bloc | Words, pauses, and hints arrive at the same time |

### Cubit

Repositories and services return a `Result` instead of throwing across layers, as in the official [Result pattern](https://docs.flutter.dev/app-architecture/design-patterns/result). The cubit turns it into a state. The first line of `load` stops double taps.

```dart
class QadaCubit extends Cubit<QadaState> {
  QadaCubit({required QadaRepository qadaRepository})
      : _qadaRepository = qadaRepository,
        super(const QadaState());

  final QadaRepository _qadaRepository;

  Future<void> load() async {
    if (state.status == QadaStatus.loading) return;
    emit(state.copyWith(status: QadaStatus.loading));
    final result = await _qadaRepository.getSummary();
    if (isClosed) return;
    switch (result) {
      case Ok(:final value):
        emit(state.copyWith(status: QadaStatus.success, summary: value));
      case Error():
        emit(state.copyWith(status: QadaStatus.failure));
    }
  }
}
```

### Bloc

```dart
class RecitationBloc extends Bloc<RecitationEvent, RecitationState> {
  RecitationBloc({required RecitationRepository recitationRepository})
      : _recitationRepository = recitationRepository,
        super(const RecitationState()) {
    on<RecitationStarted>(_onStarted, transformer: restartable());
    on<RecitationHintRequested>(_onHintRequested, transformer: droppable());
  }

  final RecitationRepository _recitationRepository;

  Future<void> _onStarted(
    RecitationStarted event,
    Emitter<RecitationState> emit,
  ) {
    emit(const RecitationState());
    return emit.forEach(
      _recitationRepository.recite(event.range),
      onData: (word) => state.copyWith(words: [...state.words, word]),
    );
  }

  // _onHintRequested reveals one word.
}
```

### Sharing data between features

A cubit or bloc never holds or listens to another one. When two features need the same data, both listen to a stream from the same repository. For example, the home and fasting screens both follow `QadaRepository`, so the remaining number always matches.

### Dependency injection

`config/` creates the services and passes them to repositories. `MultiRepositoryProvider` offers the repositories above the app. Each screen creates its own cubit or bloc, which closes when the screen is removed. Only app-wide state, such as the theme, is provided above the router.

## Offline first

Every core feature works without an internet connection or an account. The database on the phone is the source of truth. Voice is processed on the phone and is never uploaded.

After changing a table, raise `schemaVersion`, add the migration, and run `sh tool/update_schema.sh`. It regenerates the code and records the schema, and the tests then open a database from every earlier version.
