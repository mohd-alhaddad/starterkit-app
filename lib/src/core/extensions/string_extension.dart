part of 'extensions.dart';

extension StringNExtension on String? {
  String? get toNullIfEmpty {
    if (this == null || this!.trim().isEmpty) return null;
    return this;
  }

  bool get isValidUrl {
    if (this == null) return false;

    final Uri? uri = Uri.tryParse(this ?? '');
    return uri != null && uri.hasAbsolutePath && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  String? get toValidUrl {
    if (this == null) return null;
    if (isValidUrl) return this;
    return '${Env.BASE_URL.rootDomain}/files/$this';
  }
}

extension StringExtension on String {
  String get rootDomain {
    try {
      Uri uri = Uri.parse(this);
      // Returns scheme (https) and host (api.mrhoon.com)
      return '${uri.scheme}://${uri.host}';
    } catch (e) {
      // Returns original string if it's not a valid URL
      return this;
    }
  }
}

extension BoolExtension on bool {
  String get toShortLetter {
    return this == false ? 'F' : 'T';
  }

  String get toName {
    return this == false ? 'False' : 'True';
  }
}
