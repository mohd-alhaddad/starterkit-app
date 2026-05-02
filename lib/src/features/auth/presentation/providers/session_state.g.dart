// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SessionState)
final sessionStateProvider = SessionStateProvider._();

final class SessionStateProvider
    extends $NotifierProvider<SessionState, Session?> {
  SessionStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionStateHash();

  @$internal
  @override
  SessionState create() => SessionState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Session? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Session?>(value),
    );
  }
}

String _$sessionStateHash() => r'9ecc1ad94536503c59cb7d4c00db076ee5973bfa';

abstract class _$SessionState extends $Notifier<Session?> {
  Session? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<Session?, Session?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Session?, Session?>,
              Session?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
