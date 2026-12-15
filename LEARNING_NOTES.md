# CinePulse Learning Notes

## Architecture

CinePulse uses Feature-First Clean Architecture.

The intended data flow is:

`UI -> Cubit -> Repository -> API Client -> TMDB API`

### Why each layer exists

- **UI / presentation**
  - Displays data and handles user interaction.
  - Should not perform network or storage operations directly.
- **Cubit**
  - Receives UI events and exposes Loading, Success, Empty, and Error states.
- **Repository**
  - Coordinates data access and exposes domain-focused methods to the Cubit.
- **API client**
  - Sends HTTP requests and applies common Dio configuration.
- **TMDB API**
  - External source of movie data.

## Current File Relationships

### Theme relationship

`app_theme.dart -> app_colors.dart`

- `app_colors.dart` defines reusable color constants.
- `app_theme.dart` uses those constants to create `ThemeData`.
- `app.dart` is currently empty, so it does not yet apply `AppTheme.darkTheme`.

### Intended app-shell relationship

`main.dart -> app.dart -> AppTheme`

- `main.dart` should initialize environment variables, local storage, and dependency injection before running the app.
- `app.dart` should build the root `MaterialApp`/router and apply `AppTheme.darkTheme`.
- `app_router.dart` should map routes.

### Intended network relationship

`Feature Repository -> API Client -> Network Exceptions -> TMDB API`

- A feature repository should call the shared API client.
- The API client should configure Dio, base URL, timeout, headers, and the TMDB API key.
- Network exception handling should convert Dio errors into clear application errors.
- Feature Cubits should receive repository results or errors and expose UI-ready states.

### Intended dependency relationship

`main.dart -> service_locator.dart -> repositories/cubits`

- `service_locator.dart` should register shared services, repositories, and Cubits.
- `main.dart` should initialize the service locator before the app starts.
- Screens should obtain Cubits through `BlocProvider` or the configured dependency system.

## Current Naming Decision

The selected network client filename is `core/network/dio_client.dart`.

The current source file is `core/network/api_client.dart`, so it should be renamed before the network layer is implemented. The selected name should be used consistently in documentation, imports, and dependency registration.

## File Tracking Format

For each task, `PROGRESS.md` should record:

- task and status;
- files created or modified;
- verification performed;
- remaining issues;
- next logical task.

For each new concept, `LEARNING_NOTES.md` should record:

- why the concept is needed;
- which files participate;
- how data or dependencies flow between them;
- any decision or naming mismatch that affects the implementation.
