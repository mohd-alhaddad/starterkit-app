import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit_mobile/src/core/di/injection_container.dart';
import 'package:starterkit_mobile/src/features/items/data/repositories/items_repository.dart';
import 'package:starterkit_mobile/src/features/items/data/sources/items_api.dart';

final itemsApiProvider = Provider<ItemsApi>(
  (ref) => ItemsApi(ref.watch(dioClientProvider)),
);

final itemsRepositoryProvider = Provider<ItemsRepository>(
  (ref) => ItemsRepository(ref.watch(itemsApiProvider)),
);
