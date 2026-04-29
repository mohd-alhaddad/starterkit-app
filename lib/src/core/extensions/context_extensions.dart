part of 'extensions.dart';

/// Additional context extensions for utility functions.
/// Note: Design system access (colors, textStyles, etc.) is available via AppDesignSystem extension.
extension BuildContextExtensions on BuildContext {
  /// Retrieves the size of the screen using [MediaQuery.of(context).size].
  Size get mediaQuerySize => MediaQuery.sizeOf(this);

  /// Retrieves the view insets of the screen using [MediaQuery.of(context).viewInsets].
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  /// The height of the screen.
  double get height => mediaQuerySize.height;

  /// The width of the screen.
  double get width => mediaQuerySize.width;

  /// The height of the bottom system padding, adjusted for pixel ratio.
  double get statusBottomHeight =>
      View.of(this).padding.bottom / View.of(this).devicePixelRatio;

  /// The height of the top system padding, adjusted for pixel ratio.
  double get statusTopHeight =>
      View.of(this).padding.top / View.of(this).devicePixelRatio;

  /// Determines the breakpoint based on the screen width.
  /// Returns [Breakpoint.desktop] if width > 834,
  /// [Breakpoint.tablet] if width > 600, otherwise [Breakpoint.mobile].
  Breakpoint get breakpoint {
    if (width > 1024) {
      return Breakpoint.desktop; // Desktop: width > 1024px
    } else if (width > 600) {
      return Breakpoint.tablet; // Tablet: 600px < width <= 1024px
    }
    return Breakpoint.mobile; // Mobile: width <= 600px
  }

  /// Returns true if the screen size is categorized as desktop.
  bool get isDesktop => breakpoint == Breakpoint.desktop;

  /// Gets the current screen orientation
  Orientation get orientation => MediaQuery.of(this).orientation;

  /// Whether the current orientation is portrait
  bool get isPortrait => orientation == Orientation.portrait;

  /// Whether the current orientation is landscape
  bool get isLandscape => orientation == Orientation.landscape;

  /// Gets the current theme mode
  Brightness get brightness => Theme.of(this).brightness;

  /// Whether the current theme is dark
  bool get isDarkMode => brightness == Brightness.dark;

  /// Whether the current theme is light
  bool get isLightMode => brightness == Brightness.light;

  /// Whether the current locale is RTL
  bool get isRTL => Directionality.of(this) == TextDirection.rtl;

  /// Whether the current locale is LTR
  bool get isLTR => Directionality.of(this) == TextDirection.ltr;

  /// Shows a snackbar with the given message
  void showSnackBar(String message, {Duration? duration}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration ?? const Duration(seconds: 4),
      ),
    );
  }

  /// Shows an error snackbar with the given message
  void showErrorSnackBar(String message, {Duration? duration}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(this).colorScheme.error,
        duration: duration ?? const Duration(seconds: 4),
      ),
    );
  }

  /// Shows a success snackbar with the given message
  void showSuccessSnackBar(String message, {Duration? duration}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: duration ?? const Duration(seconds: 4),
      ),
    );
  }

  /// Retrieves the [AppTheme] associated with the current context.
  AppTheme get designSystem => AppDesignSystem.of(this);

  /// Returns the colors from the designSystem.
  BaseColors get designSystemColor => designSystem.colors;

  /// Returns the theme data from the context.
  ThemeData get theme => Theme.of(this);

  /// Returns the color scheme from the theme.
  BaseColors get colors => designSystem.colors;

  /// Returns the base text styles from the theme.
  BaseTextStyle get textStyles => designSystem.textStyle;

  /// Returns the base gradients from the theme.
  BaseGradients get gradients => designSystem.gradients;

  /// Returns the base corners (radii) from the theme.
  BaseCorners get corners => designSystem.corners;

  /// Returns the base insets (paddings) from the theme.
  BaseSpaces get spaces => designSystem.spaces;

  double get bottomSpace {
    if (statusBottomHeight > spaces.bottom) {
      return statusBottomHeight;
    } else {
      return statusBottomHeight + spaces.bottom;
    }
  }

  TextAlign get textAlign => isEnglish ? TextAlign.left : TextAlign.right;

  bool get isEnglish => designSystem.isEnglish;

  T language<T>(T ar, T en) {
    if (isEnglish) {
      return en;
    }
    return ar;
  }

  /// Returns the localized name based on the current locale.
  /// If the locale is Arabic, returns [arabicName], otherwise returns [englishName].
  /// Falls back to the alternative if the preferred name is null or empty.
  String localizedName(String? arabicName, String? englishName) {
    if (isEnglish) {
      return englishName?.isNotEmpty ?? false ? englishName! : (arabicName ?? '');
    }
    return arabicName?.isNotEmpty ?? false ? arabicName! : (englishName ?? '');
  }
}
