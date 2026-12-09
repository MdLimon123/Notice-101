# Notice 101

A small notice board on a single screen. Students see notices, unread ones stand out, and tapping a notice expands it in place and marks it read straight away. A failed save rolls back kindly with a Retry snackbar.

All data is fictional and served by a local mock API. No real API keys.

## Screenshots and recording

| All notices | Opened in place | Unread: all caught up |
| --- | --- | --- |
| ![All notices](docs/screenshots/notices-all.png) | ![Opened in place](docs/screenshots/notice-expanded.png) | ![All caught up](docs/screenshots/unread-all-caught-up.png) |

| Unread card, badge and swipe undo | Unread card in General, with undo |
| --- | --- |
| ![Unread badge and swipe undo](docs/screenshots/unread-badge-swipe-undo.png) | ![Unread card with undo](docs/screenshots/unread-card-undo.png) |

| Exams filter | Classes filter | General filter |
| --- | --- | --- |
| ![Exams](docs/screenshots/filter-exams.png) | ![Classes](docs/screenshots/filter-classes.png) | ![General](docs/screenshots/filter-general.png) |

| Debug menu (fail next load / save) | Bangla |
| --- | --- |
| ![Debug menu](docs/screenshots/debug-menu.png) | ![Bangla](docs/screenshots/bangla.png) |

Loading, empty, error and save-failed (rollback) screens are shown in the screen recording.

Screen recording (30 s): [Google Drive folder](https://drive.google.com/drive/folders/1ue3oyljvMdJRZmF1wPOcAOrS9uQUh0Ql?usp=sharing)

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
- **Error:** open the menu (three dots, top right), tick **Fail next load**, then pull to refresh or restart. Tap **Retry** to recover.
  The mock API runs inside the app and never touches the network, so turning the internet off does not trigger it. The debug switch does the same job on demand.
- **Rollback:** tick **Fail next save**, then open an unread notice (or tap Mark all read). The notice turns unread again and the snackbar offers Retry.
- **Language:** the same menu switches between English and Bangla.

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
- **Theme tokens only:** colours and spacing come from `core/theme`; all user text is in `assets/translations`.
- **Swipe to toggle read/unread with undo:** the card never leaves the list. The swipe flips the state through the same optimistic path, so it also rolls back on a failed save. This needed one extra mock endpoint, `POST /notices/{id}/unread`, which is not in the brief.
- **Double-tap protection:** a notice id stays in `pendingIds` while its save is in flight, and Mark all read is blocked while `markingAll` is set.
- **One selected filter at a time:** All, Unread and the categories are single-select chips, as in the wireframe. Filtering happens on the loaded list, so the unread badge always counts every unread notice. A notice opened on the Unread filter stays visible until you change filter or refresh, so the card does not vanish while you read it.
- **Riverpod retry is off:** Riverpod 3 retries failed providers by itself. That would hide the error state, so `ProviderScope(retry: ...)` returns null.
- **`published_at` is a full date-time** (the brief sample only had a time) and the JSON has a fixed `server_time`. That makes "2 h ago", "Yesterday" and weekday labels stable.
- **Read state in two places:** the mock API keeps flags in memory, and `NoticeLocalDataSource` saves them in `shared_preferences`. The repository merges the saved flags over every API response.
- **Generated files are committed** (`*.g.dart`, `*.freezed.dart`), so the app runs after `flutter pub get` without running the generator.

## What I cut

- **Real offline detection.** The mock API does not use the network, so the error state is triggered with the debug switch, not by turning the internet off.
- **Opening the attachment link.** A notice with a link shows an attachment chip, but tapping it does nothing (no `url_launcher`).
- **`GET /notices?filter=unread` in the app.** The mock API supports it, but the app filters the loaded list instead, so the badge and optimistic updates stay instant.
- **Strict layering for dependency injection.** The list controller reads the repository through a provider file in `data/`. Screens and widgets never import `data/`.
- **Widget and integration tests.** There are unit tests for the controller (rollback, retry, double tap, mark all, swipe) but none for the widgets or the mock adapter.
- **Dark mode polish.** Dark mode works from the theme but I did not tune it screen by screen.

## What I would do with more time

- Add widget tests for the card, the states and the snackbar, and tests for the mock adapter and local storage.
- Use `connectivity_plus` so a real offline state shows the error view.
- Open links with `url_launcher` and add a proper attachment type instead of one `link` field.
- Move the dependency injection to the domain edge, so `presentation/` has no import of `data/` at all.
- Announce state changes to screen readers (for example "marked as read") and add a text size check.
- Cache the notice list so the app opens instantly, then refresh in the background.

## AI usage log

All prompts, one by one, are in [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md).
