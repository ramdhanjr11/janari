# Code guidelines

Readable beats clever. These rules apply to every pull request. The [architecture](architecture.md) decides where code lives; this page decides how it looks.

## Principles

| Principle | In this project |
|---|---|
| Single responsibility | A class has one reason to change. If its description needs "and", split it. |
| Open/closed | Add a new implementation, such as another reminder type, instead of growing a `switch` in many places. |
| Liskov substitution | A fake repository can replace the real one without the cubit noticing. |
| Interface segregation | Keep abstract classes small. Nobody implements methods they do not need. |
| Dependency inversion | Cubits and blocs depend on abstract repositories passed in through the constructor. |
| KISS | Choose the simplest solution that meets the acceptance criteria. |
| DRY | Extract a rule once it is repeated a third time. Two similar lines are cheaper than a wrong abstraction. |
| YAGNI | No options, parameters, or layers for needs that do not exist yet. |
| Composition over inheritance | Build widgets from smaller widgets. Do not create base screens. |
| Fail fast | Check configuration and arguments at the edge and stop with a clear message. |

## Size limits

| Unit | Limit | When exceeded |
|---|---|---|
| Dart file | 300 lines, checked by `tool/check.sh` | Split by responsibility |
| Class | 200 lines | Move work to a collaborator |
| Function | 40 lines | Extract named steps |
| `build` method | 60 lines | Extract a widget class, not a `_buildX()` method |
| Nesting | 3 levels | Return early |
| Parameters | 4, named when there are more than 2 | Introduce a model |
| Pull request | About 400 changed lines, without generated files | Split the issue |

A limit is a signal, not a goal. Do not cut one clear function into pieces that only make sense together.

## Naming

- Follow [Effective Dart](https://dart.dev/effective-dart). Code is in English; text shown to users comes from `l10n`.
- Name classes after their component: `QadaScreen`, `QadaCubit`, `RecitationBloc`, `QadaRepository`, `NotificationService`.
- Files use `snake_case` and hold one main class.
- Booleans read as a question: `isFasting`, `hasDebt`.
- Keep Islamic terms as they are used in the app, such as `qada`, `tadarus`, `murajaah`. Do not mix them with translations.
- No abbreviations except well-known ones such as `id` and `url`.

## Dart and Flutter

- Models are immutable. Use `final` and `const` wherever possible.
- No `dynamic`, and no `!` unless the line above proves the value exists.
- Dispose controllers, subscriptions, and listeners in the class that created them.
- Check `context.mounted` after every `await` that is followed by a use of `BuildContext`.
- No expensive work in `build`. Long lists use a builder. Heavy work, such as speech recognition, runs in an isolate.
- Colors, text styles, and spacing come from the theme. No hard-coded values in feature widgets.
- Times and dates come from an injected clock, so prayer times can be tested.

## Bloc and Cubit

The [architecture](architecture.md#state-management) explains when to use which.

- One state class per feature: an immutable `QadaState` with a `QadaStatus` of `initial`, `loading`, `success`, or `failure`.
- Name events in the past tense: `RecitationStarted`, `RecitationHintRequested`. The base class is `sealed`.
- Public cubit methods return `void` or `Future<void>`. Blocs have no public methods; the view only adds events.
- Check `isClosed` before `emit` after every `await` in a cubit.
- In widgets, use `context.read` in callbacks and `BlocBuilder` or `context.select` in `build`. Navigation and messages belong in `BlocListener`.
- States hold data, not finished text or colors. The view takes those from `l10n` and the theme.
- Do not use `hydrated_bloc`. Saved data belongs in the encrypted database.
- A `BlocObserver` logs type names only, never the content of states or events, because they can hold health data.

## Error handling

- Catch specific exceptions in services and turn them into a `Result`.
- Never leave a `catch` empty. Either handle the error or pass it on.
- Users see what happened and what they can do next, never a raw exception.

## Comments

- Explain why, not what. If a comment repeats the code, delete it.
- Public classes in `domain` and `data` have a one-line `///` description.
- Rules from fiqh or tajwid cite their source next to the code.
- No commented-out code. A `TODO` names its issue: `// TODO(#12): ...`.

## Testing

| What | Test | Minimum |
|---|---|---|
| Service, repository, cubit, bloc, use case | Unit test | Every public method, including failures |
| View | Widget test on Material and Cupertino | Loading, empty, filled, and error states |
| Main flows | Integration test | Log a fast, resume tadarus, complete a recitation |

- Test cubits and blocs with `blocTest`, including the order of states.
- Use fakes from `testing/` rather than mocks.
- A bug fix starts with a test that fails because of the bug.
- Test names describe behavior: `returns three days when four of seven are repaid`.

## Dependencies

- Write it yourself if it takes a few lines. Otherwise prefer packages by the Flutter team or a verified publisher.
- Before adding a package, check its license against GPL-3.0, its last release, its open issues, and the permissions it needs.
- Commit `pubspec.lock`. Update packages in their own pull request.

## Quran text

- Text comes only from a verified source, such as Tanzil or the Indonesian Ministry of Religious Affairs standard mushaf.
- Never type, edit, or generate it, by hand or with AI. This includes test data and screenshots.
- The file is checked against a stored checksum in a test.

## Local checks

This project has no CI. Checks run on your computer before every push.

```sh
git config core.hooksPath .githooks   # once per clone
sh tool/check.sh                      # run it yourself at any time
```

The script checks the documentation, file length, formatting, static analysis, and tests. It needs [Node.js](https://nodejs.org), the Flutter version pinned in `.fvmrc` (run `fvm use` once with [FVM](https://fvm.app)), and the bloc tools (`fvm dart pub global activate bloc_tools`). Do not skip it with `--no-verify`.
