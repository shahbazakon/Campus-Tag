# Student Management App (Clean Architecture)

A production-ready Flutter starter for a student management application following Clean Architecture, SOLID principles, and layered separation of concerns.

## Setup
1. Ensure Flutter (latest stable) is installed and on PATH.
2. From repo root:
   ```bash
   flutter pub get
   flutter test
   flutter run
   ```
3. For iOS/macOS, run `pod install` inside `ios/` or `macos/` after fetching dependencies.

## Architecture Overview
- **Presentation**: UI, widgets, BLoC/Cubit for state, navigation, and interaction.
- **Domain**: Business rules, entities, use cases, and repository contracts.
- **Data**: Data sources (remote/local), models, and repository implementations.
- **Core**: Cross-cutting concerns (constants, error handling, networking, theming, utilities, shared widgets).
- **Dependency Injection**: Centralized via `get_it` in `lib/injection_container.dart`.

## Folder Structure
- `lib/core`: Shared building blocks (constants, error, network, theme, utils, widgets).
- `lib/data`: Data sources, models, repository implementations.
- `lib/domain`: Entities, repository abstractions, use cases.
- `lib/presentation`: UI pages, widgets, and BLoC/Cubit.
- `lib/main.dart`: App entrypoint wiring DI, theme, routes, and global observers.
- `test/`: Unit tests for core utilities and features.

## Conventions
- Enforce strict linting (`analysis_options.yaml`).
- Keep functions small, pure, and testable; avoid logic in UI widgets.
- Prefer immutability, explicit types, and constructor DI.
- Add documentation for public members and complex flows.
