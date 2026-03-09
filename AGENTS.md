# AGENTS.md - BotiCerca

Flutter/Dart mobile app for finding nearby liquor stores ("botillerias") in Santiago, Chile.
Dark-themed UI with gold accent, Spanish (Chilean) language, OpenStreetMap-based maps.

## Build & Run Commands

```bash
# Install dependencies
flutter pub get

# Run the app (debug)
flutter run

# Run on a specific device
flutter run -d chrome          # Web
flutter run -d windows         # Windows desktop
flutter run -d <device-id>     # Specific device (use `flutter devices` to list)

# Build release
flutter build apk              # Android APK
flutter build appbundle        # Android App Bundle
flutter build ios              # iOS (requires macOS)
flutter build web              # Web
flutter build windows          # Windows desktop

# Static analysis (linting)
flutter analyze

# Format all Dart files
dart format lib/
dart format test/

# Check formatting without modifying
dart format --set-exit-if-changed lib/
```

## Testing

```bash
# Run all tests
flutter test

# Run a single test file
flutter test test/widget_test.dart

# Run tests matching a name pattern
flutter test --name "description substring"

# Run with coverage
flutter test --coverage
```

Note: The `test/` directory is currently empty. When adding tests, use the `flutter_test`
package (already a dev dependency). Place test files in `test/` mirroring the `lib/` structure.

## Project Structure

```
lib/
  main.dart              -- App entry point (MaterialApp, routes, theme)
  data/                  -- Static/mock data
  models/                -- Data model classes (StoreModel, PromotionModel, ReviewModel)
  routes/                -- Centralized named route definitions (AppRoutes)
  screens/               -- Full-page screen widgets (12 screens)
  theme/                 -- App theme configuration (AppTheme)
  widgets/               -- Reusable widget components (cards, star rating)
```

## Code Style Guidelines

### Dart SDK & Flutter Version

- Dart SDK: `^3.11.1`
- Linting: `package:flutter_lints/flutter.yaml` (see `analysis_options.yaml`)
- Always run `flutter analyze` before committing -- zero warnings policy.

### Imports

- **Order**: Flutter/package SDK imports first, then local relative imports.
- **Local imports**: Always use relative paths (`../models/store_model.dart`), never package self-imports (`package:boticerca/...`).
- **No aliases**: Do not use `as` import aliases.
- **No combinators**: Do not use `show`/`hide` on imports (exception: `export` directives).

```dart
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/store_card.dart';
```

### Naming Conventions

| Element            | Convention     | Example                          |
|--------------------|----------------|----------------------------------|
| Files              | `snake_case`   | `store_detail_screen.dart`       |
| Classes            | `PascalCase`   | `StoreDetailScreen`              |
| Private classes    | `_PascalCase`  | `_FilterChip`, `_StatusBadge`    |
| Variables/fields   | `camelCase`    | `distanceKm`, `isOpen`           |
| Private state      | `_camelCase`   | `_currentIndex`, `_selectedSort` |
| Constants          | `camelCase`    | `AppTheme.primary` (not UPPER_SNAKE_CASE) |
| Route strings      | kebab-case     | `'/store-detail'`, `'/create-review'` |
| Models             | `PascalCase` + `Model` suffix | `StoreModel`, `ReviewModel` |
| Screens            | `PascalCase` + `Screen` suffix | `HomeScreen`, `MapScreen` |
| Card widgets       | `PascalCase` + `Card` suffix | `StoreCard`, `PromotionCard` |

### Class & Widget Patterns

- **Models**: Immutable classes with `final` fields and `const` constructors. All constructor
  parameters must be `required` named parameters. No optional/nullable fields.

```dart
class StoreModel {
  final String id;
  final String name;
  final double rating;

  const StoreModel({
    required this.id,
    required this.name,
    required this.rating,
  });
}
```

- **StatelessWidget**: Use for screens/widgets with no mutable state. Use `const` constructor
  with `{super.key}`.
- **StatefulWidget**: Use `setState()` for local UI state. No external state management.
- **Private helper widgets**: Define at the bottom of the same file as the parent widget.
  Prefix with `_` (e.g., `_FilterChip`, `_StatusBadge`).
- **One public class per file** for screens and widgets.

### Formatting

- Use `dart format` defaults (no custom line length or formatting overrides).
- Trailing commas on all multi-line argument lists (enforced by `dart format`).

### Theme & Colors

- All colors and theme data are centralized in `lib/theme/app_theme.dart`.
- Reference colors via `AppTheme.primary`, `AppTheme.backgroundDark`, etc.
- Do not use hardcoded color literals in widget code.
- Primary color: `#FFC105` (gold/amber). Background: `#1A1814` (dark).
- Typography: Google Fonts "Be Vietnam Pro".

### Navigation

- All routes are defined in `lib/routes/app_routes.dart` as `static const String` fields.
- Navigate using `Navigator.pushNamed(context, AppRoutes.routeName)`.
- Use `pushReplacementNamed` for auth/onboarding flows.
- Add new routes to both `AppRoutes` constants and the `routes` map getter.

### Error Handling

- Use `errorBuilder` on `Image.network` to show fallback icons. Discard error params
  with `(_, _, _)`.
- Use `SnackBar` via `ScaffoldMessenger.of(context).showSnackBar()` for user-facing feedback.
- When adding async operations, wrap in `try/catch` and show error feedback via `SnackBar`.

### Comments

- Use inline `//` comments as section markers in large `build()` methods to separate
  UI sections (e.g., `// Header`, `// Search Bar`, `// Store List`).
- Do not add doc comments (`///`) unless the class/method has non-obvious behavior.
- Keep comments minimal and meaningful.

### Data Layer

- Mock data lives in `lib/data/mock_data.dart` as a class with `static const` lists.
- Models have no serialization (no `fromJson`/`toJson`) -- add these when integrating a real API.

### Dependencies

Key packages in `pubspec.yaml`:
- `flutter_map` + `latlong2` for maps (OpenStreetMap, not Google Maps)
- `google_fonts` for typography
- `smooth_page_indicator` for onboarding dots
- `flutter_lints` for static analysis

When adding new dependencies, run `flutter pub get` and verify with `flutter analyze`.
