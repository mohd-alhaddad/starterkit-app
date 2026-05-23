import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterkit_mobile/src/core/either/either.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';
import 'package:starterkit_mobile/src/features/auth/data/di/di.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/session.dart';
import 'package:starterkit_mobile/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/session_state.dart';

part 'login_controller.g.dart';

@Riverpod(keepAlive: true)
class LoginController extends _$LoginController {
  @override
  Future<void> build() async {}

  Future<Either<Failure, Session>> login(LoginRequest request) async {
    state = const AsyncLoading();
    final authRepository = ref.read(authRepositoryProvider);
    final either = await authRepository.login(request);
    if (either.isRight) {
      final sessionStateNotifier = ref.read(sessionStateProvider.notifier);
      await sessionStateNotifier.updateSession(either.right);
    }
    state = const AsyncData(null);
    return either;
  }

  Future<Either<Failure, Session>> register(RegisterRequest request) async {
    state = const AsyncLoading();
    final authRepository = ref.read(authRepositoryProvider);
    final either = await authRepository.register(request);
    if (either.isRight) {
      final sessionStateNotifier = ref.read(sessionStateProvider.notifier);
      await sessionStateNotifier.updateSession(either.right);
    }
    state = const AsyncData(null);
    return either;
  }
}
