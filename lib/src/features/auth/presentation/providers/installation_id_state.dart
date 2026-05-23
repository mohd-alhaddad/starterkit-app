import 'package:starterkit_mobile/src/features/auth/data/di/di.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'installation_id_state.g.dart';

@Riverpod(keepAlive: true)
class InstallationIdState extends _$InstallationIdState {
  @override
  Future<String?> build() async {
    final authRepo = ref.read(authRepositoryProvider);
    final installationId = await authRepo.getInstallationId();
    return installationId;
  }
}
