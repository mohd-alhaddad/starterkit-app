import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/core/services/local_notification_service.dart';
import 'package:starterkit/src/features/auth/data/models/shift.dart';
import 'package:starterkit/src/features/auth/presentation/providers/shift_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shift_notification_state.g.dart';

/// Notification IDs for shift reminders.
/// Using constants to ensure consistent IDs for cancellation.
class _NotificationIds {
  static const int check1InReminder = 1001;
  static const int check1In = 1002;
  static const int check1OutReminder = 1003;
  static const int check1Out = 1004;
  static const int check2InReminder = 1005;
  static const int check2In = 1006;
  static const int check2OutReminder = 1007;
  static const int check2Out = 1008;
}

/// Provider that watches shift data and schedules notifications.
///
/// Automatically schedules notifications when shift data is available
/// and re-schedules when shift times change.
@Riverpod(keepAlive: true)
class ShiftNotificationState extends _$ShiftNotificationState {
  final _notificationService = LocalNotificationService.instance;

  @override
  Future<void> build() async {
    final shift = await ref.watch(shiftStateProvider.future);

    if (shift != null) {
      _scheduleShiftNotifications(shift);
    }
  }

  /// Schedule all notifications for the given shift.
  Future<void> _scheduleShiftNotifications(Shift shift) async {
    // Cancel existing notifications first
    await _notificationService.cancelAllNotifications();

    // Request permissions if needed
    await _notificationService.requestPermissions();

    // Schedule notifications for each check time
    if (shift.check1In != null) {
      await _scheduleCheckNotifications(
        timeString: shift.check1In!,
        reminderId: _NotificationIds.check1InReminder,
        exactId: _NotificationIds.check1In,
        isCheckIn: true,
        periodLabel: '1',
      );
    }

    if (shift.check1Out != null) {
      await _scheduleCheckNotifications(
        timeString: shift.check1Out!,
        reminderId: _NotificationIds.check1OutReminder,
        exactId: _NotificationIds.check1Out,
        isCheckIn: false,
        periodLabel: '1',
      );
    }

    if (shift.check2In != null) {
      await _scheduleCheckNotifications(
        timeString: shift.check2In!,
        reminderId: _NotificationIds.check2InReminder,
        exactId: _NotificationIds.check2In,
        isCheckIn: true,
        periodLabel: '2',
      );
    }

    if (shift.check2Out != null) {
      await _scheduleCheckNotifications(
        timeString: shift.check2Out!,
        reminderId: _NotificationIds.check2OutReminder,
        exactId: _NotificationIds.check2Out,
        isCheckIn: false,
        periodLabel: '2',
      );
    }

    debugPrint('Shift notifications scheduled successfully');
  }

  /// Schedule reminder (15 min before) and exact-time notifications.
  Future<void> _scheduleCheckNotifications({
    required String timeString,
    required int reminderId,
    required int exactId,
    required bool isCheckIn,
    required String periodLabel,
  }) async {
    final time = _parseTimeString(timeString);
    if (time == null) {
      debugPrint('Failed to parse time: $timeString');
      return;
    }

    final reminderTime = time.subtract(const Duration(minutes: 15));

    final title = LocaleKeys.shift_notification_title.tr();
    final exactBody = isCheckIn
        ? LocaleKeys.shift_notification_check_in.tr()
        : LocaleKeys.shift_notification_check_out.tr();
    final reminderBody = isCheckIn
        ? LocaleKeys.shift_notification_check_in_reminder.tr()
        : LocaleKeys.shift_notification_check_out_reminder.tr();

    // Schedule 15-minute reminder
    await _notificationService.scheduleNotification(
      id: reminderId,
      title: title,
      body: reminderBody,
      scheduledTime: reminderTime,
    );

    // Schedule exact time notification
    await _notificationService.scheduleNotification(
      id: exactId,
      title: title,
      body: exactBody,
      scheduledTime: time,
    );
  }

  /// Parse time string (e.g., "08:00" or "14:30") to DateTime for today.
  DateTime? _parseTimeString(String timeString) {
    try {
      final parts = timeString.split(':');
      if (parts.length < 2) return null;

      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);

      final now = DateTime.now();
      return DateTime(now.year, now.month, now.day, hour, minute);
    } catch (e) {
      debugPrint('Error parsing time string "$timeString": $e');
      return null;
    }
  }

  /// Manually refresh notifications (e.g., after login).
  Future<void> refreshNotifications() async {
    ref.invalidateSelf();
  }
}
