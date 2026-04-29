import 'package:starterkit/flavors.dart';

import 'package:starterkit/main.dart' as runner;

Future<void> main() async {
  F.appFlavor = Flavor.development;
  await runner.main();
}
