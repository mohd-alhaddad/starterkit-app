part of 'extensions.dart';

extension DateExtensions on DateTime {
  List<DateTime> getXDatesAfterDate([int? numberOfDays]) {
    final nextXDays = List.generate(numberOfDays ?? 30, (index) => add(Duration(days: index + 1)));

    return nextXDays;
  }

  String get arabicWeekday {
    return DateFormat.EEEE('ar').format(this);
  }

  String get arabicMonth {
    return DateFormat.MMMM('ar').format(this);
  }

  // String weekdayName(BuildContext context) {
  //   return DateFormat.EEEE(context.locale.languageCode).format(this);
  // }

  String get weekdayName {
    return DateFormat.EEEE().format(this);
  }

  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  String get formattedDate {
    return DateFormat('dd/MM/yyyy', 'en').format(this);
  }

  String get formattedTime {
    return DateFormat('HH:mm', 'en').format(this);
  }

  /// Returns the number of calendar days between this date and [other].
  /// Always non-negative.
  int daysUntil(DateTime? other) {
    if (other == null) return 0;

    // Normalize
    final start = DateTime(year, month, day);
    final end = DateTime(other.year, other.month, other.day);

    return end.difference(start).inDays.abs() + 1;
  }

  String get toTimeAgo {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inMinutes < 1) {
      return LocaleKeys.just_now.tr();
    }

    if (difference.inMinutes == 1) {
      return LocaleKeys.one_minute_ago.tr();
    }

    if (difference.inMinutes < 60) {
      return LocaleKeys.n_minutes_ago.tr(args: [difference.inMinutes.toString()]);
    }

    if (difference.inHours == 1) {
      return LocaleKeys.one_hour_ago.tr();
    }

    if (difference.inHours < 10) {
      return LocaleKeys.n_hours_ago.tr(args: [difference.inHours.toString()]);
    }
    if (difference.inHours < 24) {
      return LocaleKeys.nn_hours_ago.tr(args: [difference.inHours.toString()]);
    }

    // Days logic
    if (difference.inDays == 1) {
      return LocaleKeys.yesterday.tr();
    }

    if (difference.inDays == 2) {
      return LocaleKeys.two_days_ago.tr();
    }

    if (difference.inDays <= 10) {
      return LocaleKeys.n_days_ago.tr(args: [difference.inDays.toString()]);
    }

    // أكثر من 3 أيام → تاريخ + وقت
    return _formatDateTime(this);
  }

  String get greetingMessage {
    final hour = this.hour;
    if (hour >= 5 && hour < 12) {
      return LocaleKeys.good_morning.tr();
    } else {
      return LocaleKeys.good_evening.tr();
    }
  }
}

extension TimeOfDayArabic on TimeOfDay {
  String get toLongString {
    final hour = hourOfPeriod.toString().padLeft(2, '0');
    final minute = this.minute.toString().padLeft(2, '0');
    final period = this.period == DayPeriod.am ? 'صباحا' : 'مساءً';
    return '$hour:$minute $period';
  }
}

extension TimeAgoExtension on DateTime {
  String _formatDateTime(DateTime date) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final day = twoDigits(date.day);
    final month = twoDigits(date.month);
    final year = date.year;

    final hour = twoDigits(date.hour);
    final minute = twoDigits(date.minute);

    return '$day/$month/$year $hour:$minute';
  }
}
