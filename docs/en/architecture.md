# Architecture

Janari follows the official [Flutter app architecture guide](https://docs.flutter.dev/app-architecture): MVVM with a UI layer, a data layer, and a domain layer that is added only when needed.

## Layers

| Component | Responsibility | May use | Must not |
|---|---|---|---|
| View | Draws the state and sends user events | Its own view model | Hold business logic or call a repository |
| View model | Turns app data into UI state and exposes commands | Repositories, use cases | Import widgets or use `BuildContext` |
| Use case (optional) | Combines repositories or holds logic shared by several view models | Repositories | Hold UI state |
| Repository | Single source of truth for one type of data: caching, retries, mapping to domain models | Services | Know another repository |
| Service | Wraps one data source, such as a database, a platform API, or the speech model | The data source | Hold state |

Data flows one way: service → repository → view model → view. User events travel back through commands.

## Folder structure

UI is grouped by feature, data is grouped by type, as in the official [case study](https://docs.flutter.dev/app-architecture/case-study).

```text
lib/
  main.dart                 one entry point for every environment
  config/                   AppConfig and dependency setup
  routing/                  go_router routes
  l10n/                     Indonesian and English strings
  utils/                    Result, Command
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
      view_models/          <feature>_view_model.dart
      widgets/              <feature>_screen.dart
        material/           Android view
        cupertino/          iOS view
test/                       mirrors lib/
testing/                    fakes and sample models
```

## One feature, two platforms

Android uses Material 3 and iOS uses Cupertino. Both views share one view model, so a rule is written and tested once.

- `<feature>_screen.dart` receives the view model and picks the view for the platform. This is the only place in a feature that checks the platform.
- Platform views contain layout only. If both need the same calculation, it belongs in the view model.
- Do not force one layout on both platforms. Each follows its own section of the [design guidelines](design-guidelines.md).

## Packages

| Need | Package | Status |
|---|---|---|
| Dependency injection | `provider` | Recommended by the Flutter guide |
| Navigation | `go_router` | Recommended by the Flutter guide |
| Immutable models | `freezed` | Recommended by the Flutter guide |
| State | `ChangeNotifier` and `Listenable` | Part of the Flutter SDK |
| Lints | `flutter_lints` | Recommended by the Flutter guide |
| Material 3 and Cupertino widgets | `material_ui`, `cupertino_ui` | Proposed, confirm while scaffolding |
| Native iOS 26 bars and controls | `adaptive_platform_ui` | Proposed, test on a real iPhone first |
| Local database | `drift` | Proposed, confirm in the storage issue |

Adding any other package needs a reason in the pull request. See [dependencies](code-guidelines.md#dependencies).

## Results and commands

Repositories and services return a `Result` instead of throwing across layers. View models expose user actions as commands, which prevent double taps and report running and error states. Both patterns come from the official [design patterns](https://docs.flutter.dev/app-architecture/design-patterns).

```dart
class QadaViewModel extends ChangeNotifier {
  QadaViewModel({required QadaRepository qadaRepository})
      : _qadaRepository = qadaRepository {
    load = Command0(_load)..execute();
  }

  final QadaRepository _qadaRepository;
  late final Command0<void> load;

  QadaSummary? _summary;
  QadaSummary? get summary => _summary;

  Future<Result<void>> _load() async {
    final result = await _qadaRepository.getSummary();
    if (result case Ok(:final value)) _summary = value;
    notifyListeners();
    return result;
  }
}
```

## Offline first

Every core feature works without an internet connection or an account. The database on the phone is the source of truth. Voice is processed on the phone and is never uploaded.
