import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

class FileCacheService {
  FileCacheService(this._dio);

  final Dio _dio;

  Future<String> _getCacheDirectory() async {
    final directory = await getApplicationDocumentsDirectory();
    final cachePath = '${directory.path}/file_cache';
    final cacheDir = Directory(cachePath);
    if (!await cacheDir.exists()) {
      await cacheDir.create(recursive: true);
    }
    return cachePath;
  }

  String _generateFileName(String url) {
    final bytes = utf8.encode(url);
    final hash = sha256.convert(bytes);
    final extension = url.split('.').last.split('?').first;
    return '${hash.toString()}.$extension';
  }

  Future<String> getCachePath(String url) async {
    final cacheDir = await _getCacheDirectory();
    final fileName = _generateFileName(url);
    return '$cacheDir/$fileName';
  }

  Future<bool> isFileCached(String url) async {
    final path = await getCachePath(url);
    return File(path).exists();
  }

  /// Future <String?> is file cached  return its local path otherwise return null
  Future<String?> getCachePathIfExist(String url) async {
    final path = await getCachePath(url);
    final exist = await File(path).exists();
    if (exist) return path;
    return null;
  }

  Future<File> downloadFile(String url, {ProgressCallback? onReceiveProgress}) async {
    final path = await getCachePath(url);
    await _dio.download(url, path, onReceiveProgress: onReceiveProgress);
    return File(path);
  }

  Future<void> clearCache() async {
    final cacheDir = await _getCacheDirectory();
    final directory = Directory(cacheDir);
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  }
}
