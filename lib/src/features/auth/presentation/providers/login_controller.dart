import 'package:starterkit/src/core/either/either.dart';
import 'package:starterkit/src/core/models/api_response.dart';
import 'package:starterkit/src/core/network/error/failure.dart';
import 'package:starterkit/src/features/auth/data/di/di.dart';
import 'package:starterkit/src/features/auth/data/models/session.dart';
import 'package:starterkit/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit/src/features/auth/presentation/providers/installation_id_state.dart';
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controller.g.dart';

@Riverpod(keepAlive: true)
class LoginController extends _$LoginController {
  @override
  Future<void> build() async {}

  Future<Either<Failure, ApiResponse<Session?>>> login(LoginRequest request) async {
    state = const AsyncLoading();
    final authRepository = ref.read(authRepositoryProvider);

    // final installationId = '1234567890';
    final installationId = await ref.read(installationIdStateProvider.future);

    if (installationId != null && installationId.isNotEmpty) {
      request.mobileSerailNo = installationId;
    }

    final either = await authRepository.login(request);
    if (either.isRight && either.right.data != null) {
      final sessionStateNotifier = ref.read(sessionStateProvider.notifier);
      await sessionStateNotifier.updateSession(either.right.data!);
    }
    return either;
  }
}
