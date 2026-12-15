# CinePulse Project Plan

## Status Legend

- [x] Completed and verified
- [ ] Pending
- [~] In progress

## Phase 1: Core Foundation & App Shell

- [x] Add the approved project dependencies.
- [x] Create the dark color tokens.
- [x] Create the dark app theme.
- [ ] Configure environment loading.
- [x] Add network exception handling.
- [x] Add the Dio API client.
- [ ] Add the image helper.
- [ ] Add the debouncer.
- [ ] Set up Hive local storage.
- [ ] Create the app shell.
- [ ] Add shared presentation widgets.

Current phase: Phase 1.

## Phase 2: Home

- [ ] Create movie and genre models.
- [ ] Create the home repository.
- [ ] Create home Cubit and states.
- [ ] Add trending, popular, and top-rated movie loading.
- [ ] Add genre filtering.
- [ ] Create the home UI.

## Phase 3: Search & Movie Details

- [ ] Create the search repository and Cubit.
- [ ] Create search UI and debounce behavior.
- [ ] Create movie detail models and repository.
- [ ] Create movie detail Cubit and states.
- [ ] Add cast and trailer integration.

## Phase 4: Local Watchlist, DI & Routing

- [ ] Create the Hive watchlist repository.
- [ ] Create watchlist Cubit and UI.
- [ ] Register dependencies with GetIt.
- [ ] Add routing and bottom navigation.
- [ ] Integrate the completed features.

## Phase 5: Supabase (Optional, Last)

- [ ] Add authentication.
- [ ] Add cloud watchlist synchronization.

## Current Decision

- Selected filename: `core/network/dio_client.dart`.
- The existing empty `core/network/api_client.dart` should be renamed to `dio_client.dart` before implementing the network layer.
 