import 'package:starterkit/src/core/providers/connectivity_provider.dart';
import 'package:starterkit/src/features/auth/data/di/di.dart';
import 'package:starterkit/src/features/auth/data/models/shift.dart';
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shift_state.g.dart';

@Riverpod(keepAlive: true)
class ShiftState extends _$ShiftState {
  @override
  Future<Shift?> build() async {
    final session = ref.watch(sessionStateProvider);
    ref.watch(connectivityStatusProvider);

    if (session?.employee.shiftId != null) {
      final authRepository = ref.read(authRepositoryProvider);
      final either = await authRepository.getShift(
        session!.employee.shiftId!,
      );
      if (either.isRight) {
        return either.right;
      }
      throw either.left;
    }
    return null;
  }
}
