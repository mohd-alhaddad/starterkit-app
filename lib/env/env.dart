// lib/prod_env.dart
import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(name: 'Env', path: '.env')
final class Env {

  @EnviedField(varName: 'BASE_URL')
  static String BASE_URL = _Env.BASE_URL;


}
