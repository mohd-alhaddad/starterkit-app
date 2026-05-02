import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit/src/features/auth/data/di/di.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';
import 'package:starterkit/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';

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

  Future<bool> updateMe(UpdateMeRequest request) async {
    final repo = ref.read(authRepositoryProvider);
    final either = await repo.updateMe(request);
    if (either.isRight) {
      await ref.read(sessionStateProvider.notifier).updateUser(either.right);
      state = AsyncData(either.right);
      return true;
    }
    return false;
  }

  Future<bool> resendVerificationEmail(String email) async {
    final repo = ref.read(authRepositoryProvider);
    return repo.resendVerificationEmail(email);
  }
}

final profileControllerProvider =
    AsyncNotifierProvider<ProfileController, User?>(ProfileController.new);
