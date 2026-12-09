# Notice 101

A small notice board on a single screen. Students see notices, unread ones stand out, and tapping a notice expands it in place and marks it read straight away. A failed save rolls back kindly with a Retry snackbar.

All data is fictional and served by a local mock API. No real API keys.

## Screenshots and recording

| Notices | Opened in place | Save failed (rollback) |
| --- | --- | --- |
| _todo_ | _todo_ | _todo_ |

| Loading | Empty | Error |
| --- | --- | --- |
| _todo_ | _todo_ | _todo_ |

Screen recording (30 s): _todo_

Screenshots go in `docs/screenshots/`.

## How to run

Requirements: Flutter stable (3.44+), Dart 3.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # riverpod + freezed codegen
flutter run
```

Checks:

```bash
flutter analyze
dart format --set-exit-if-changed .
```

### Verifying the states

- **Loading:** the mock API answers after a 5 second delay, so skeletons stay visible on launch.
- **Empty:** empty the `notices` array in `assets/mock/notices.json` (or comment out the response).
- **Error:** turn the internet off, or use the debug switch to make the next load fail once, then tap Retry.
- **Rollback:** use the debug switch to make the next save fail once, then open an unread notice.

## Stack

Flutter, `flutter_riverpod` + `riverpod_annotation` (codegen), `go_router`, `dio`, `freezed`, `easy_localization` (English and Bangla), `shared_preferences`.

## Structure

```
lib/
  core/            theme, network, router, storage, l10n, shared widgets
  features/notices/
    data/          datasources (mock API), models, repository implementation
    domain/        entities, repository interface
    presentation/  providers, screens, widgets
assets/
  mock/            notices.json (12 notices, English and Bangla)
  translations/    en.json, bn.json
```

Screens and widgets never import the data layer; they only talk to providers, which depend on the domain repository interface.

## Key decisions

- **Feature-first folders** with data / domain / presentation, as the brief requires.
- **Mock API with a Dio adapter**, so the repository uses the same code path a real backend would.
- **Optimistic mark-as-read** with rollback: the UI updates at once, and if the save fails the notice goes back to unread and a snackbar offers Retry.
- **Read state kept in two places:** in memory inside the mock API, and in local storage so it survives a restart.
- **Unread is not shown by colour alone:** bold title, a "New" label and a marker, while read items fade back.
- **Theme tokens only:** colours and spacing come from `core/theme`; no hard-coded user text.

## What I cut

_To be filled in at the end._

## What I would do with more time

_To be filled in at the end._

## AI usage log

All prompts, one by one, are in [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md).
