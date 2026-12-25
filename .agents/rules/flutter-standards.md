# Flutter & Riverpod Coding Standards

## Architecture (Clean Architecture)
- Organize code by feature and layer under `lib/`:
  - `lib/core/`: Shared theme, errors/failures, constants, logging, platform bridge interfaces, and utilities.
  - `lib/features/<feature>/domain/`: Pure Dart entities, repository interfaces, and use cases. No Flutter UI or platform channel imports here.
  - `lib/features/<feature>/data/`: Repository implementations, local DB/storage data sources, DTOs/mappers, and native audio engine adapters.
  - `lib/features/<feature>/presentation/`: Riverpod controllers/notifiers, screens, and reusable widgets.
- **Dependency rule**: `presentation -> domain <- data`. Domain must remain independent of Flutter widgets, Android/iOS plugins, and storage details so iOS support can be added cleanly later.

## Riverpod State Management
- Use `AsyncNotifier` / `Notifier` (and `StreamProvider` for continuous native telemetry like playback position, audio route, and sample rate) rather than legacy `ChangeNotifier`.
- Keep providers granular and scoped: separate high-frequency state (e.g., playback position ticks) from low-frequency state (e.g., current track metadata, queue, EQ bands) to prevent unnecessary widget rebuilds.
- Use `ref.select(...)` in widgets when observing specific fields of a larger state object.
- Dispose resources deterministically via `ref.onDispose(...)`; never leak `StreamSubscription`s or native handles.

## Error Handling
- Use typed failures (`sealed class AppFailure` or `Result<T, Failure>`) across domain and data boundaries instead of throwing raw exceptions into the UI.
- Catch platform/FFI/I/O errors at the data layer, log structured context without leaking sensitive user file paths in release builds, and surface actionable user-facing messages.
- Never silently swallow errors in `catch` blocks.

## Performance & Code Quality
- Prefer `const` constructors, `ListView.builder` / `SliverList` for large music libraries (10,000+ tracks), and `RepaintBoundary` around animated elements (spectrum visualizers, scrolling marquees, seekbars).
- Offload heavy Dart work (e.g., large library indexing, palette extraction, JSON parsing) to background `Isolate`s (`Isolate.run` / `compute`), never the main UI isolate.
- Cache decoded album artwork with bounded memory (`ResizeImage` / `cacheWidth` / disk LRU) to avoid OOM on high-res cover art.
- Do not invent package names or versions; verify `pubspec.yaml` before referencing dependencies.
- Keep `dart analyze` and `dart format` clean with zero warnings.
