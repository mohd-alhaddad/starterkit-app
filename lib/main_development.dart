import 'package:starterkit_mobile/flavors.dart';

import 'package:starterkit_mobile/main.dart' as runner;

Future<void> main() async {
  F.appFlavor = Flavor.development;
  await runner.main();
}
