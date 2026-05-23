import 'package:easy_localization/easy_localization.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';

/// Formats a [DateTime] (or ISO-8601 string) as a localized human-readable
/// "time ago" string. Maps to the kit's existing locale keys:
///
///   <  1 minute   → just_now
///      1 minute   → one_minute_ago
///   <  1 hour     → n_minutes_ago
///      1 hour     → one_hour_ago
///   <  24 hours   → n_hours_ago / nn_hours_ago
///      1 day ago  → yesterday
///      2 days ago → two_days_ago
///   <  7 days     → n_days_ago
///   ≥  7 days     → falls back to localized short date (Mar 5)
///
/// `nn_hours_ago` is the "11+ hours" plural form (Arabic switches grammar at
/// 11). For English they're the same string with the same `{}` placeholder.
String humanizeRelative(
  Object? value, {
  DateTime? now,
  String? localeOverride,
}) {
  if (value == null) return '';
  final dt = _toDateTime(value);
  if (dt == null) return value.toString();

  final reference = now ?? DateTime.now();
  final diff = reference.difference(dt);

  if (diff.isNegative) {
    // Server time is ahead of device — most likely a small clock skew.
    // Show "just now" rather than "in 3 seconds" which looks broken.
    return LocaleKeys.just_now.tr();
  }

  final seconds = diff.inSeconds;
  if (seconds < 60) return LocaleKeys.just_now.tr();

  final minutes = diff.inMinutes;
  if (minutes == 1) return LocaleKeys.one_minute_ago.tr();
  if (minutes < 60) {
    return LocaleKeys.n_minutes_ago.tr().replaceFirst('{}', '$minutes');
  }

  final hours = diff.inHours;
  if (hours == 1) return LocaleKeys.one_hour_ago.tr();
  if (hours < 24) {
    final key =
        hours >= 11 ? LocaleKeys.nn_hours_ago : LocaleKeys.n_hours_ago;
    return key.tr().replaceFirst('{}', '$hours');
  }

  final days = diff.inDays;
  if (days == 1) return LocaleKeys.yesterday.tr();
  if (days == 2) return LocaleKeys.two_days_ago.tr();
  if (days < 7) {
    return LocaleKeys.n_days_ago.tr().replaceFirst('{}', '$days');
  }

  // ≥ a week: drop to a short locale-aware date instead of "37 days ago"
  // which is hard to scan in a list. `intl`'s `DateFormat.MMMd()` picks
  // "Mar 5" in English, "5 مارس" in Arabic.
  final locale = localeOverride;
  return DateFormat.MMMd(locale).format(dt);
}

DateTime? _toDateTime(Object value) {
  if (value is DateTime) return value;
  if (value is String) {
    try {
      return DateTime.parse(value).toLocal();
    } catch (_) {
      return null;
    }
  }
  return null;
}
