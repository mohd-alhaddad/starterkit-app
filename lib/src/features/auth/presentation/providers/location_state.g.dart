// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LocationState)
final locationStateProvider = LocationStateProvider._();

final class LocationStateProvider
    extends $AsyncNotifierProvider<LocationState, LocationModel?> {
  LocationStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationStateHash();

  @$internal
  @override
  LocationState create() => LocationState();
}

String _$locationStateHash() => r'1a669e0889781053b5eb1d47e1d603d3e26aeba1';

abstract class _$LocationState extends $AsyncNotifier<LocationModel?> {
  FutureOr<LocationModel?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<LocationModel?>, LocationModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<LocationModel?>, LocationModel?>,
              AsyncValue<LocationModel?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
