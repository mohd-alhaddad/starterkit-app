import 'package:starterkit_mobile/src/core/enums/enums.dart';
import 'package:path/path.dart' as p;

abstract class FileUtil {
  static FilesExtensionType? getFileExtension(String? filePath) {
    final fileExtension = filePath == null
        ? null
        : p.extension(filePath).replaceFirst('.', '');
    return FilesExtensionType.fromString(fileExtension?.toLowerCase());
  }
}
