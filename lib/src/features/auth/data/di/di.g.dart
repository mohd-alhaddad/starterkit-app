// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'di.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authApi)
final authApiProvider = AuthApiProvider._();

final class AuthApiProvider
    extends $FunctionalProvider<AuthApi, AuthApi, AuthApi>
    with $Provider<AuthApi> {
  AuthApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authApiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authApiHash();

  @$internal
  @override
  $ProviderElement<AuthApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthApi create(Ref ref) {
    return authApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthApi>(value),
    );
  }
}

String _$authApiHash() => r'136f3ccfc83f7af7e3bdcb58d8cbd2bb526e1d04';

@ProviderFor(authLocalSecureStorage)
final authLocalSecureStorageProvider = AuthLocalSecureStorageProvider._();

final class AuthLocalSecureStorageProvider
    extends
        $FunctionalProvider<
          AuthLocalSecureStorage,
          AuthLocalSecureStorage,
          AuthLocalSecureStorage
        >
    with $Provider<AuthLocalSecureStorage> {
  AuthLocalSecureStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authLocalSecureStorageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authLocalSecureStorageHash();

  @$internal
  @override
  $ProviderElement<AuthLocalSecureStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthLocalSecureStorage create(Ref ref) {
    return authLocalSecureStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthLocalSecureStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthLocalSecureStorage>(value),
    );
  }
}

String _$authLocalSecureStorageHash() =>
    r'b8051d914b046bb199c337181cc3eb3059172a7f';

@ProviderFor(authLocalStorage)
final authLocalStorageProvider = AuthLocalStorageProvider._();

final class AuthLocalStorageProvider
    extends
        $FunctionalProvider<
          AuthLocalStorage,
          AuthLocalStorage,
          AuthLocalStorage
        >
    with $Provider<AuthLocalStorage> {
  AuthLocalStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authLocalStorageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authLocalStorageHash();

  @$internal
  @override
  $ProviderElement<AuthLocalStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthLocalStorage create(Ref ref) {
    return authLocalStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthLocalStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthLocalStorage>(value),
    );
  }
}

String _$authLocalStorageHash() => r'9245209a9bf3a3c4e84d4390c3e5af0aaf469862';

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'8887b8a486ed0e0bb8c7b521ecb1811e9a8379d1';
