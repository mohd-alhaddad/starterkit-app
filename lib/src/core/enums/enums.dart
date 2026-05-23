import 'package:starterkit_mobile/src/core/extensions/extensions.dart';

enum Breakpoint { desktop, tablet, mobile }

enum AppThemeMode { light, dark }

enum Days { sunday, monday, tuesday, wednesday, thursday, friday, saturday }

enum Currency { saudiRiyal }

enum ResponseStatus { T, F }

enum FilesExtensionType {
  jpg,
  jpeg,
  png,
  pdf,
  doc,
  docx,
  xls,
  xlsx,
  ppt,
  pptx,
  txt,
  csv;

  static FilesExtensionType? fromString(String? value) {
    return FilesExtensionType.values.firstWhereOrNull(
      (e) => e.name.toLowerCase() == value?.toLowerCase(),
    );
  }
}

enum DocFileType { image, file }
