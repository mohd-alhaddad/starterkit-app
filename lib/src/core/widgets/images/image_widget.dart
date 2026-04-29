part of '../widgets.dart';

enum ImageType { asset, network, svgAsset, svgNetwork, file, unknown }

class ImageWidget extends StatelessWidget {
  const ImageWidget(
    this.path, {
    this.width,
    this.height,
    this.borderRadius,
    this.fit,
    this.color,
    this.border,
    this.isCircle = false,
    this.fromPackage = true,
    this.placeholderBuilder,
    this.errorBuilder,
    super.key,
  });

  final String? path;
  final double? width;
  final double? height;
  final BorderRadiusGeometry? borderRadius;
  final BoxBorder? border;
  final BoxFit? fit;
  final Color? color;
  final bool isCircle;
  final bool fromPackage;
  final Widget? placeholderBuilder;
  final Widget? errorBuilder;

  ImageType _determineImageType(String path) {
    final isSvg = path.endsWith('.svg');

    final isNetwork =
        Uri.tryParse(path)?.scheme == 'http' ||
        Uri.tryParse(path)?.scheme == 'https' ||
        path.contains('oss.siolla');
    final isAsset = !isNetwork;

    if (isSvg) {
      return isNetwork ? ImageType.svgNetwork : ImageType.svgAsset;
    }
    if (path.startsWith('/')) {
      return ImageType.file;
    }
    if (isAsset) {
      return ImageType.asset;
    }
    if (isNetwork) {
      return ImageType.network;
    }
    return ImageType.unknown;
  }

  @override
  Widget build(BuildContext context) {
    final imageType = _determineImageType(path ?? '');

    switch (imageType) {
      case ImageType.asset:
        return ImageAssets(
          path,
          width: width,
          height: height,
          borderRadius:
              borderRadius ??
              (isCircle ? BorderRadius.all(context.corners.full) : null),
          fit: fit,
          color: color,
          border: border,
        );
      case ImageType.network:
        return ImageNetworkWidget(
          path,
          width: width,
          height: height,
          color: color,
          borderRadius:
              borderRadius ??
              (isCircle ? BorderRadius.all(context.corners.full) : null),
          fit: fit,
          border: border,
          errorBuilder: errorBuilder,
          placeholderBuilder: placeholderBuilder,
        );
      case ImageType.svgAsset:
        return ImageSvgAsset(
          path!,
          width: width,
          height: height,
          borderRadius:
              borderRadius ??
              (isCircle ? BorderRadius.all(context.corners.full) : null),
          fit: fit,
          color: color,
          border: border,
          fromPackage: fromPackage,
        );
      case ImageType.svgNetwork:
        return ImageCacheNetworkSVG(
          path!,
          width: width,
          height: height,
          borderRadius:
              borderRadius ??
              (isCircle ? BorderRadius.all(context.corners.full) : null),
          fit: fit ?? BoxFit.contain,
          colorFilter: color == null
              ? null
              : ColorFilter.mode(color!, BlendMode.srcIn),
          border: border,
          placeholderBuilder: (context) =>
              placeholderBuilder ?? const SizedBox(),
          errorWidget: errorBuilder,
        );
      case ImageType.file:
        return ImageFileWidget(
          path!,
          width: width,
          height: height,
          borderRadius:
              borderRadius ??
              (isCircle ? BorderRadius.all(context.corners.full) : null),
          fit: fit,
          color: color,
          border: border,
        );
      case ImageType.unknown:
        return Container();
    }
  }
}
