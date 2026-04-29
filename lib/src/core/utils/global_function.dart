Iterable<Map<String, dynamic>> toIterableMap(dynamic data) {
  final result = <Map<String, dynamic>>[];
  try {
    if (data == null) return result;
    for (final item in data as Iterable) {
      result.add(
        (item as Map<dynamic, dynamic>)
            .map((key, value) => MapEntry(key.toString(), value)),
      );
    }
  } catch (e) {
    return result;
  }
  return result;
}

Map<String, dynamic> toMap(dynamic data) {
  var result = <String, dynamic>{};
  try {
    if (data == null) return result;
    result = (data as Map).map((key, value) => MapEntry(key.toString(), value));
  } catch (e) {
    return result;
  }
  return result;
}


Future<void> tryCatch(Future<void> Function() function) async {
  try {
    await function();
  } catch (e) {}
}

String dynamicToString(dynamic value) => value.toString();
