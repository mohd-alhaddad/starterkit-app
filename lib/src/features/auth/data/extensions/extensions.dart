import 'package:starterkit/src/features/auth/data/enums/enums.dart';
import 'package:starterkit/src/features/auth/data/models/shift.dart';

extension ShiftNEx on Shift? {
  CheckType get checkType {
    if (this == null) return CheckType.checkIn;

    final now = DateTime.now();
    final times = <DateTime, CheckType>{};

    void addTime(String? timeStr, CheckType type) {
      if (timeStr == null) return;
      final parts = timeStr.split(':');
      if (parts.length < 2) return;

      final time = DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(parts[0]),
        int.parse(parts[1]),
        parts.length > 2 ? int.parse(parts[2]) : 0,
      );
      times[time] = type;
    }

    addTime(this!.check1In, CheckType.checkIn);
    addTime(this!.check2In, CheckType.checkIn);
    addTime(this!.check1Out, CheckType.checkOut);
    addTime(this!.check2Out, CheckType.checkOut);

    if (times.isEmpty) return CheckType.checkIn;

    DateTime? closestTime;
    Duration? minDiff;

    times.forEach((time, type) {
      final diff = now.difference(time).abs();
      if (minDiff == null || diff < minDiff!) {
        minDiff = diff;
        closestTime = time;
      }
    });

    return times[closestTime!] ?? CheckType.checkIn;
  }
}
