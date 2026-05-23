# Design system — colors

This document describes where color tokens live, what they are for, and how to change them safely.

## Architecture

| Piece | File | Role |
|--------|------|------|
| **Raw palettes** | `colors/app_colors.dart` (part of `app_theme.dart`) | Fixed hex steps: `primary_*`, `grey_*`, `blue_*`, `red_*`, `green_*`, `yellow_*`, plus `inputFillColor`. |
| **Semantic tokens** | `colors/light_theme_colors.dart` | Maps raw values to names the UI should prefer: `textPrimary`, `fillColor`, `brandColorPrimary50`, etc. |
| **Contract** | `colors/base_colors.dart` | Abstract getters every theme implementation must supply. |
| **Injection** | `app_design_system.dart` | `AppDesignSystem` wraps the tree and exposes `AppTheme` via `AppDesignSystem.of(context)`. |
| **Material bridge** | `app_theme.dart` → `ThemeData` | Scaffold background, bottom sheet color, divider thickness, etc. Most **brand** color usage should still go through `context.colors`, not only `Theme.of(context).colorScheme`. |

The app constructs a single `AppTheme()` in `lib/app.dart` and passes it into `AppDesignSystem`. Today the active color implementation is **`_LightThemeColors`** (light palette). Adding dark mode later means implementing another `BaseColors` class and switching which instance `AppTheme` assigns to `colors`.

## Using colors in widgets

Prefer **semantic** tokens when they fit (`textPrimary`, `fillColor`, `borderBaseTertiary`). Use **scale** tokens (`primary500`, `grey200`, `red600`) for components that need a specific step (chips, charts, badges).

Import the barrel that exports `BuildContext` extensions (your feature likely already imports `package:starterkit_mobile/src/core/extensions/extensions.dart` or a path that re-exports it):

```dart
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';

// In build():
color: context.colors.textPrimary,
backgroundColor: context.colors.fillColor,
border: Border.all(color: context.colors.borderBaseTertiary),
```

Shortcuts on `BuildContext` (from `context_extensions.dart`):

- `context.colors` → `BaseColors` (same as `context.designSystem.colors`)
- `context.designSystem` → full `AppTheme` (text styles, spaces, corners, gradients)

`AppDesignSystem.of(context)` asserts if the widget is not under `AppDesignSystem` (normally guaranteed by `App`).

## Semantic tokens — intended use

| Token | Typical use |
|--------|-------------|
| `textPrimary` | Main body and titles on light surfaces. |
| `textSecondary` | Supporting text, subtitles. |
| `textTertiary` | Hints, de-emphasized labels. |
| `textBasePrimary` / `textBaseSecondary` | Alternate text neutrals (`#333333`, `#4D4D4D`) when you need a fixed neutral outside the grey scale. |
| `textBrandPrimary` | Text or icons that should read as **brand** (maps to primary 600). |
| `textIconsDisabled` | Disabled labels/icons. |
| `white` / `black` | High-contrast fills and overlays. |
| `fillColor` | Input backgrounds and soft filled regions (includes `inputFillColor` `#FAFAFA`). |
| `brandColorPrimary50` / `brandColorPrimary100` | Very light brand-tinted surfaces (highlights, selected soft backgrounds). |
| `borderBaseTertiary` | Default subtle borders and dividers where a single token is enough. |
| `baseSecondary` | Secondary UI chrome (e.g. light separators / inactive chrome `#CCCCCC`). |

## Scale tokens — intended use

| Family | Typical use |
|--------|----------------|
| **primary50 → primary1000** | Brand gradient: marketing blocks, primary buttons, links, focus rings. Mid steps skew indigo/violet (`#6B6CFF` region). |
| **grey50 → grey1000** | Surfaces, borders, icons, neutral text when semantic tokens are not enough. |
| **blue*** | Informational states, “info” chips, links that should read as informational rather than brand. |
| **red*** | Errors, destructive actions, danger chips. |
| **green*** | Success, positive status (see also widgets such as status chips). |
| **yellow*** | Warnings, pending, attention without error. |

Gradients (`context.gradients.*`) are defined separately in `gradients/light_theme_gradients.dart` and are used for richer surfaces (cards, headers); they are **not** the same as flat `primary*` fills.

## How to change colors

### 1. Adjust the global brand or neutrals (most common)

Edit **`colors/app_colors.dart`**:

- Change `primary_*` to shift the whole brand ramp (keep steps ordered from light → dark for consistency).
- Change `grey_*` for app-wide neutral temperature and contrast.
- Change `inputFillColor` if default input/sheet fill should change.

Then run the analyzer; `light_theme_colors.dart` already wires semantics to these fields (e.g. `textPrimary => grey_1000`).

### 2. Change meaning without changing the raw ramp

Edit **`colors/light_theme_colors.dart`** only—for example point `textSecondary` to `grey_700` instead of `grey_800`, or map `textBrandPrimary` to `primary_500` instead of `primary_600`.

### 3. Add or rename a semantic token

1. Add an abstract getter on **`colors/base_colors.dart`**.
2. Implement it on **`_LightThemeColors`** in `light_theme_colors.dart` (map to `_AppColors` fields or `const Color(...)`).
3. Use `context.colors.yourNewToken` in widgets.

### 4. Add dark mode (future)

1. Create e.g. `dark_theme_colors.dart` with a class implementing `BaseColors` (and optionally a dark `_AppColors` mixin or different constants).
2. In `AppTheme`, choose light vs dark `colors` based on brightness or an injected flag (and align `ThemeData` `brightness`, `scaffoldBackgroundColor`, etc.).
3. Keep **semantic** names stable so widgets rarely branch on theme.

### 5. Material `ColorScheme` / `ThemeData`

`ThemeData` in `app_theme.dart` uses a minimal `ColorScheme.light()` and does not mirror every design token. If you want Material components (e.g. `FilledButton`) to follow the same brand automatically, extend `themeData` to set `colorScheme: ColorScheme.light(primary: colors.primary500, …)` and keep those values in sync with `BaseColors` or derive them from `colors` in one place.

## Files quick reference

```
lib/src/config/themes/
├── README.md                 ← this file
├── app_theme.dart            ← ThemeData + parts declaration
├── app_design_system.dart    ← InheritedWidget for AppTheme
├── colors/
│   ├── app_colors.dart       ← raw hex scales (edit here for global hues)
│   ├── base_colors.dart      ← API contract
│   └── light_theme_colors.dart ← semantic mapping for light theme
└── gradients/
    └── light_theme_gradients.dart ← gradients (separate from flat colors)
```

## Related (non-color) tokens

Same `AppTheme` also exposes **text styles** (`context.textStyles`), **radii** (`context.corners`), **spacing** (`context.spaces`), and **gradients** (`context.gradients`). Changing color alone does not update typography or spacing; adjust the matching parts under `app_theme.dart` part files when doing a full re-skin.
