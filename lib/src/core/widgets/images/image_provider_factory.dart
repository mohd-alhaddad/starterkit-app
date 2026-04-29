part of '../widgets.dart';

class ImageProviderFactory {
  static ImageType _determineType(String path) {
    final isSvg = path.toLowerCase().endsWith('.svg');

    final uri = Uri.tryParse(path);
    final isNetwork =
        (uri?.scheme == 'http' || uri?.scheme == 'https') ||
        path.contains('oss.siolla');

    if (isSvg) {
      return isNetwork ? ImageType.svgNetwork : ImageType.svgAsset;
    }
    if (path.startsWith('/')) return ImageType.file;
    if (isNetwork) return ImageType.network;
    if (!isNetwork) return ImageType.asset;
    return ImageType.unknown;
  }

  static ImageProvider createProvider(String path, {bool fromPackage = true}) {
    final type = _determineType(path);
    switch (type) {
      case ImageType.asset:
        return AssetImage(path);
      case ImageType.network:
        return CachedNetworkImageProvider(path);
      default:
        return FileImage(File(path));
    }
  }
}
