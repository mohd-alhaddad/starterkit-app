import 'package:starterkit/src/features/auth/data/di/di.dart';
import 'package:starterkit/src/features/auth/data/models/jwt.dart';
import 'package:starterkit/src/features/auth/data/models/session.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_state.g.dart';

@Riverpod(keepAlive: true)
class SessionState extends _$SessionState {
  @override
  Session? build() => null;

  set session(Session? session) => state = session;

  Future<void> startUpApp() async {
    final authRepository = ref.read(authRepositoryProvider);
    final session = await authRepository.getLocalSession();
    state = session;
  }

  Future<void> updateToken(Jwt token) async {
    if (state != null) {
      final authRepository = ref.read(authRepositoryProvider);

      state = state!.copyWith(jwt: token);

      authRepository.updateLocalSession(state!);
    }
  }

  Future<void> updateUser(User user) async {
    if (state != null) {
      final authRepository = ref.read(authRepositoryProvider);

      state = state!.copyWith(employee: user);

      authRepository.updateLocalSession(state!);
    }
  }

  Future<void> logout() async {
    final authRepository = ref.read(authRepositoryProvider);
    await authRepository.logout();
    state = null;
  }

  Future<void> updateSession(Session session) async {
    final authRepository = ref.read(authRepositoryProvider);
    await authRepository.updateLocalSession(session);
    state = session;
  }
}
