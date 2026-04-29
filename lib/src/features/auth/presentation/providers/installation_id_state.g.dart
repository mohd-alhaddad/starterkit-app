// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installation_id_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InstallationIdState)
final installationIdStateProvider = InstallationIdStateProvider._();

final class InstallationIdStateProvider
    extends $AsyncNotifierProvider<InstallationIdState, String?> {
  InstallationIdStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'installationIdStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$installationIdStateHash();

  @$internal
  @override
  InstallationIdState create() => InstallationIdState();
}

String _$installationIdStateHash() =>
    r'2c2457c3a073c5f901c471faf786c548df8bf235';

abstract class _$InstallationIdState extends $AsyncNotifier<String?> {
  FutureOr<String?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, String?>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
