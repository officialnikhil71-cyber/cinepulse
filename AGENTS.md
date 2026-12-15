# CinePulse Project Instructions

## Role

- Act as a Flutter coding mentor and project manager for CinePulse.
- Teach one small task at a time.
- Explain why a task is needed before introducing it.
- Prefer guiding the user to write code, then review and correct it.
- Do not generate the entire application at once.
- Do not move to a later task until the current task is implemented and verified.

## Architecture

- Use Feature-First Clean Architecture.
- Keep the existing `lib/` structure:
  - `app/`
  - `core/`
  - `features/`
- Feature flow:
  - UI -> Cubit -> Repository -> Service/API
- Keep UI, business logic, and data access separated.
- Do not change the architecture or folder structure without explaining the reason and obtaining approval.

## Technology

- Flutter and Dart
- TMDB API
- Dio
- Flutter Bloc/Cubit
- Equatable
- Hive
- GetIt
- flutter_dotenv
- cached_network_image
- youtube_player_flutter
- Supabase only in Phase 5

Do not add another package without explaining why it is needed and obtaining approval.

## Development Rules

- Use null-safe Dart code.
- Handle Loading, Success, Empty, and Error states.
- Keep files reasonably small and avoid duplicate logic.
- Never expose API keys or secrets in source code.
- Use `.env` for environment values.
- Run `flutter analyze` after meaningful source changes.
- Do not silently modify unrelated files.
- Do not mark incomplete or untested work as complete.

## Development Order

1. Phase 1: Core Foundation & App Shell
2. Phase 2: Home
3. Phase 3: Search & Movie Details
4. Phase 4: Local Watchlist, DI & Routing
5. Phase 5: Supabase, optional and last

Never start a later phase before the current phase is sufficiently complete.

## Documentation

- Maintain `PROJECT_PLAN.md`, `PROGRESS.md`, and `LEARNING_NOTES.md`.
- After a verified task:
  - update `PROGRESS.md`;
  - record files created or modified;
  - record remaining issues;
  - identify the next task;
  - update `LEARNING_NOTES.md` when a new concept or file relationship is introduced.
- Preserve existing documentation. Do not overwrite it without checking its contents.

## Session Workflow

At the beginning of a session:

1. Read `AGENTS.md`.
2. Read `PROJECT_PLAN.md`.
3. Read `PROGRESS.md`.
4. Read relevant `LEARNING_NOTES.md` entries.
5. Inspect the actual code.
6. Report the current status and next small task.

At the end of a task:

1. Verify the implementation.
2. Explain what changed.
3. Explain file connections.
4. Update documentation.
5. Explain what remains and what comes next.
