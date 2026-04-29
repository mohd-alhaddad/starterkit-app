# Starterkit - Service Booking App


## 🚀 Features

- **Booking-Focused Experience**: Designed for users to explore, search, and book wedding and event venues with ease
- **Multilingual**: Supports English, Arabic
- **Clean Architecture**: Domain-driven design with separation of concerns
- **Material Design 3**: Modern UI with design system tokens
- **State Management**: Riverpod 2.x for reactive state management
- **Type-safe Navigation**: Auto-route with guards and nested routing
- **Responsive Design**: Flutter ScreenUtil for adaptive layouts
- **Firebase Integration**: Authentication, messaging, and analytics
- **Error Monitoring**: Sentry integration for production error tracking
- **Multiple Flavors**: Development, staging, and production environments

## 📁 Project Structure


```

## Riverpod Files Generation

To generate Riverpod files, use:

```bash
flutter pub run build_runner watch -d
```

## Code Consistency and Readability

Ensure consistency and readability by formatting your code:

```bash
dart format .
To fix code issues, run:
```

# Code Fixes

If you need to fix code issues, you can use the following command:

```bash
dart fix --apply
```

## Remove Unused Imports

Remove unused imports with:

```bash
dart fix --apply --code=unused_import
```

## Localization Update

To update localization, run:

```bash
dart run easy_localization:generate -f keys -S assets/translations -o codegen_loader.g.dart
```

## Assets Update

Update assets by running:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Update Icons (flutter_icons)

To update app icons, use:

```bash
flutter pub run flutter_launcher_icons
```

## Build apk

To build flavor apk, use:

```bash
flutter build apk --flavor development --target=lib/main_development.dart --debug
```

## Build apk

To build flavor apk, use:

```bash
flutter build apk --flavor production --target=lib/main_production.dart --debug
```
## Build apk

To build flavor apk, use:

```bash
flutter build appbundle --flavor production --target=lib/main_production.dart
```
```
## Run apk

To build flavor apk, use:

```bash
flutter run -d SM A546B --flavor production --target=lib/main_production.dart
```

## Run flavors

To run flavors, use:

```bash
flutter pub run flutter_flavorizr
```

## Live Templates

To streamline the development process, the following live templates can be added to Android Studio:

1. **Colors**
    - **Abbreviation**: `col`
    - **Template**: `context.colors.$value$`
    - **Description**: Inserts the color scheme from the theme.

2. **Text Styles**
    - **Abbreviation**: `txt`
    - **Template**: `context.textStyles.$value$`
    - **Description**: Inserts the base text styles from the theme.

3. **Gradients**
    - **Abbreviation**: `gra`
    - **Template**: `context.gradients.$value$`
    - **Description**: Inserts the base gradients from the theme.

4. **Corners**
    - **Abbreviation**: `cor`
    - **Template**: `context.corners.$value$`
    - **Description**: Inserts the base corners (radii) from the theme.

5. **Shadows**
    - **Abbreviation**: `sha`
    - **Template**: `context.shadows.$value$`
    - **Description**: Inserts the base shadows from the theme.

6. **Insets**
    - **Abbreviation**: `ins`
    - **Template**: `context.insets.$value$`
    - **Description**: Inserts the base insets (paddings) from the theme.

7. **Spaces**
    - **Abbreviation**: `spa`
    - **Template**: `context.spaces.$value$`
    - **Description**: Inserts the base spaces from the theme.
