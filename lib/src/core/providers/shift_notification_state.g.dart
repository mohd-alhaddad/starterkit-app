// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shift_notification_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider that watches shift data and schedules notifications.
///
/// Automatically schedules notifications when shift data is available
/// and re-schedules when shift times change.

@ProviderFor(ShiftNotificationState)
final shiftNotificationStateProvider = ShiftNotificationStateProvider._();

/// Provider that watches shift data and schedules notifications.
///
/// Automatically schedules notifications when shift data is available
/// and re-schedules when shift times change.
final class ShiftNotificationStateProvider
    extends $AsyncNotifierProvider<ShiftNotificationState, void> {
  /// Provider that watches shift data and schedules notifications.
  ///
  /// Automatically schedules notifications when shift data is available
  /// and re-schedules when shift times change.
  ShiftNotificationStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shiftNotificationStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shiftNotificationStateHash();

  @$internal
  @override
  ShiftNotificationState create() => ShiftNotificationState();
}

String _$shiftNotificationStateHash() =>
    r'dd78a7fb9d4847ff8fd701dff67ad47efcf3177e';

/// Provider that watches shift data and schedules notifications.
///
/// Automatically schedules notifications when shift data is available
/// and re-schedules when shift times change.

abstract class _$ShiftNotificationState extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
