// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shift_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ShiftState)
final shiftStateProvider = ShiftStateProvider._();

final class ShiftStateProvider
    extends $AsyncNotifierProvider<ShiftState, Shift?> {
  ShiftStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shiftStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shiftStateHash();

  @$internal
  @override
  ShiftState create() => ShiftState();
}

String _$shiftStateHash() => r'8967f1489cf7a47b6914a469096d1b3fb310f607';

abstract class _$ShiftState extends $AsyncNotifier<Shift?> {
  FutureOr<Shift?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Shift?>, Shift?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Shift?>, Shift?>,
              AsyncValue<Shift?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
