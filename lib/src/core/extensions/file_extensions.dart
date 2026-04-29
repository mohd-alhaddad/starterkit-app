part of 'extensions.dart';

extension XFileSizeExtension on XFile {
  Future<int> get sizeInBytes async {
    return File(path).length();
  }

  Future<String> get sizeFormatted async {
    final bytes = await sizeInBytes;
    return _formatBytes(bytes);
  }

  String _formatBytes(int bytes, [int decimals = 2]) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
    final i = (log(bytes) / log(1024)).floor();
    final size = bytes / pow(1024, i);
    return '${size.toStringAsFixed(decimals)} ${suffixes[i]}';
  }
}
