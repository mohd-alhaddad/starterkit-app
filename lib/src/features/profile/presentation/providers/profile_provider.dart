import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';
import 'package:starterkit_mobile/src/features/auth/data/di/di.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/user.dart';
import 'package:starterkit_mobile/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/session_state.dart';

class ProfileController extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async {
    final session = ref.watch(sessionStateProvider);
    return session?.user;
  }

  Future<void> refresh() async {
    final repo = ref.read(authRepositoryProvider);
    final either = await repo.fetchMe();
    if (either.isRight) {
      await ref.read(sessionStateProvider.notifier).updateUser(either.right);
      state = AsyncData(either.right);
    }
  }

  /// Returns `null` on success, the [Failure] on error. Callers use
  /// `FormErrors.fromFailure(...)` to render banner + per-field hints.
  Future<Failure?> updateMe(UpdateMeRequest request) async {
    final repo = ref.read(authRepositoryProvider);
    final either = await repo.updateMe(request);
    if (either.isRight) {
      await ref.read(sessionStateProvider.notifier).updateUser(either.right);
      state = AsyncData(either.right);
      return null;
    }
    return either.left;
  }

  Future<bool> resendVerificationEmail(String email) async {
    final repo = ref.read(authRepositoryProvider);
    return repo.resendVerificationEmail(email);
  }

  /// Upload (or replace) the signed-in user's avatar. Returns null on
  /// success, the [Failure] on error. Refreshes the session user on success.
  Future<Failure?> uploadAvatar(File file) async {
    final repo = ref.read(authRepositoryProvider);
    final either = await repo.uploadAvatar(file);
    if (either.isRight) {
      await ref.read(sessionStateProvider.notifier).updateUser(either.right);
      state = AsyncData(either.right);
      return null;
    }
    return either.left;
  }
}

final profileControllerProvider =
    AsyncNotifierProvider<ProfileController, User?>(ProfileController.new);
