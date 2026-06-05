# Havenly — Flutter App

A Flutter mobile application for browsing, filtering, and saving residential property listings for **rent** or **sale**.

Built with **Clean Architecture** + **BLoC** state management.

---

## Architecture

```
lib/
├── core/
│   ├── constants/        # App-wide strings and config
│   ├── error/            # Failures & Exceptions
│   ├── theme/            # AppTheme, AppColors
│   ├── usecases/         # Base UseCase abstract class
│   └── widgets/          # Shared widgets (ListingCard, etc.)
│
├── features/
│   ├── listings/
│   │   ├── data/
│   │   │   ├── datasources/   # Remote & Local datasources
│   │   │   ├── models/        # ListingModel (JSON serializable)
│   │   │   └── repositories/  # ListingRepositoryImpl
│   │   ├── domain/
│   │   │   ├── entities/      # Listing, ListingFilter (pure Dart)
│   │   │   ├── repositories/  # ListingRepository (abstract)
│   │   │   └── usecases/      # GetListings, GetListingById, ToggleFavorite
│   │   └── presentation/
│   │       ├── bloc/          # ListingsBloc, Events, States
│   │       ├── pages/         # ListingsPage
│   │       └── widgets/       # FilterBar
│   │
│   └── detail/
│       └── presentation/
│           └── pages/         # ListingDetailPage
│
├── injection/
│   └── injection.dart    # GetIt DI setup
│
└── main.dart
```

### Layer responsibilities

| Layer            | Responsibility                                             |
| ---------------- | ---------------------------------------------------------- |
| **Domain**       | Business logic, entities, abstract repositories, use cases |
| **Data**         | API calls, local cache, model ↔ entity mapping             |
| **Presentation** | BLoC + UI widgets                                          |

---

## Tech stack

| Package                                 | Use                                       |
| --------------------------------------- | ----------------------------------------- |
| `flutter_bloc`                          | State management                          |
| `equatable`                             | Value equality for states/events/entities |
| `get_it`                                | Dependency injection                      |
| `dartz`                                 | Functional error handling (`Either`)      |
| `dio`                                   | HTTP client                               |
| `shared_preferences`                    | Local favorite persistence                |
| `cached_network_image`                  | Async image loading with cache            |
| `json_annotation` + `json_serializable` | JSON model generation                     |

---

## Getting started

```bash
# Install dependencies
flutter pub get

# Generate JSON serialization code
dart run build_runner build --delete-conflicting-outputs

# Run (dev / with mock data)
flutter run
```

---

## Mock vs Real API

The app ships with **mock data** (6 Addis Ababa listings) so it runs without a backend.

To switch to the real API:

1. Update `AppConstants.baseUrl` in `lib/core/constants/app_constants.dart`
2. In `lib/injection/injection.dart`, set `useMock: false` in `ListingRepositoryImpl`
3. Swap `MockListingLocalDatasource` → `ListingLocalDatasourceImpl`

---

## Running tests

```bash
flutter test
```

Tests cover:

- `ListingsBloc` — state transitions for Load, Error, Toggle Favorite
- `ListingRepositoryImpl` — filtering, cache fallback, error mapping

---

## Features

- ✅ Browse all listings (rent + sale)
- ✅ Filter by type (rent/sale), property type, bedroom count
- ✅ Pull-to-refresh
- ✅ Infinite scroll / pagination
- ✅ Favorite toggle (persisted locally)
- ✅ Full detail screen with image gallery
- ✅ Agent contact card
- ✅ Clean Architecture with strict layer separation
- ✅ BLoC for all state management
- ✅ Offline-ready (cached listings fallback)

# Home-Store
