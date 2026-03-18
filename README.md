# Demo Catalog (Azulon Test Task)

A Flutter app that demonstrates product catalog loading, handling of basic network errors, and favorite state management without unnecessary architectural complexity.

## Goal

Build a clean and readable demo flow for the test task:
- load catalog data from API;
- display core UI states (loading, success, empty, error);
- support `favorite` toggling with sync between list and details;
- demonstrate error scenarios through the real app pipeline.

## Stack

- Flutter
- Dart
- Dio (HTTP)
- Provider (`ChangeNotifier`) for UI state
- SharedPreferences for local favorites storage
- flutter_test for unit/widget tests

## Architecture Approach

The project uses a simple layered flow without over-engineering:
- `presentation` handles UI and state reaction;
- `data` handles API/parsing and local storage;
- `domain` contains the repository abstraction;
- manual DI through `AppDependencies` (no GetIt/singletons, no hidden UI dependencies).

Error mapping is centralized in `DataResult<T>`.

## Project Structure

```text
lib/
  app/
    app.dart
    app_dependencies.dart
    theme/
  core/
    network/api_endpoints.dart
    result/data_result.dart
  features/
    home/presentation/
      pages/home_page.dart
      widgets/scenario_button.dart
    catalog/
      data/
        datasources/catalog_remote_data_source.dart
        datasources/favorites_local_data_source.dart
        models/catalog_model.dart
        repositories/catalog_repository_impl.dart
      domain/
        repositories/catalog_repository.dart
      presentation/
        pages/catalog_page.dart
        pages/catalog_details_page.dart
        providers/catalog_provider.dart
        widgets/catalog_item_tile.dart
test/
  features/catalog/data/models/catalog_model_test.dart
  features/catalog/presentation/providers/catalog_provider_test.dart
  features/catalog/data/datasources/favorites_local_data_source_test.dart
  widget_test.dart
```

## Screens and Features

### HomePage

Entry screen with demo scenario buttons:
- `Success`
- `Network Error`
- `404 Not Found`
- `Server Error`
- `Parse Error`

Each button opens `CatalogPage` with a corresponding dependency (different `itemsUrl`) from `AppDependencies`.

### CatalogPage

- Loads data via `CatalogProvider`.
- Shows states:
  - `CircularProgressIndicator`
  - item list
  - `No items found.`
  - error state with `Back` button (`Назад`)
- Each card has favorite toggle.

### CatalogDetailsPage

- Shows selected item details.
- Allows favorite toggle from AppBar.
- Favorite state is synchronized with the list because both screens use the same `CatalogProvider` instance.

## Favorite State

- Source of truth in UI: `CatalogProvider.items`.
- `toggleFavorite` uses optimistic update and rollback if persistence fails.
- Persistence: `FavoritesLocalDataSource` stores favorite IDs in `SharedPreferences`.
- On catalog loading, repository merges remote items with local favorite IDs.

## Local Category Images

- `CatalogModel` builds `categoryImageAsset` during JSON parsing.
- Path format:
  - `assets/images/<normalized_category>.png`
- Missing file fallback is handled in UI via `Image.asset(..., errorBuilder: ...)` to:
  - `assets/images/no_image_placeholder.png`

## Demo Error Scenarios

Scenarios are configured via endpoint URLs in `ApiEndpoints` and pass through the standard pipeline (`data source -> repository -> DataResult -> provider -> UI`):
- `Network Error` -> network issue message
- `404 Not Found` -> resource not found message
- `Server Error (5xx)` -> server issue message
- `Parse Error` -> parsing error message

Message mapping is centralized in `DataResult._mapErrorMessage`.

## Run

```bash
flutter pub get
flutter run
```

## How to Verify Scenarios

1. Launch the app.
2. On `HomePage`, tap scenario buttons one by one.
3. Verify each case shows expected state/message.

## Tests

Run all tests:

```bash
flutter test
```

Run static analysis:

```bash
flutter analyze
```
