import 'package:starterkit_mobile/src/core/di/injection_container.dart';
import 'package:starterkit_mobile/src/core/enums/enums.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_notifier.g.dart';

@Riverpod(keepAlive: true)
class ThemeNotifier extends _$ThemeNotifier {
  @override
  Future<AppThemeMode> build() async {
    state = const AsyncData(AppThemeMode.light);
    final stringThemeMode = ref.read(localStorageProvider).get('theme');
    final themeMode = AppThemeMode.values.firstWhereOrNull(
      (element) => element.name == stringThemeMode,
    );
    if (themeMode != null) {
      return themeMode;
    }
    return AppThemeMode.light;
  }

  set mode(AppThemeMode value) {
    ref.read(localStorageProvider).insert('theme', value.name);
    state = AsyncData(value);
  }
}
