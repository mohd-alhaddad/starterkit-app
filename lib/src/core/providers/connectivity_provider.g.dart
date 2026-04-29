// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connectivity_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConnectivityStatus)
final connectivityStatusProvider = ConnectivityStatusProvider._();

final class ConnectivityStatusProvider
    extends $NotifierProvider<ConnectivityStatus, ConnectivityStatusEnum> {
  ConnectivityStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityStatusProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityStatusHash();

  @$internal
  @override
  ConnectivityStatus create() => ConnectivityStatus();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectivityStatusEnum value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectivityStatusEnum>(value),
    );
  }
}

String _$connectivityStatusHash() =>
    r'c0513da83a0cac1f79fd7811db14316d64180a42';

abstract class _$ConnectivityStatus extends $Notifier<ConnectivityStatusEnum> {
  ConnectivityStatusEnum build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<ConnectivityStatusEnum, ConnectivityStatusEnum>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ConnectivityStatusEnum, ConnectivityStatusEnum>,
              ConnectivityStatusEnum,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
