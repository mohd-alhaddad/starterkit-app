import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit/src/features/contributions/data/di/di.dart';
import 'package:starterkit/src/features/contributions/data/models/contribution_resource.dart';

final contributionDetailProvider =
    FutureProvider.autoDispose.family<ContributionResource, int>((ref, id) async {
  final repo = ref.watch(contributionsRepositoryProvider);
  final either = await repo.getOne(id);
  if (either.isLeft) throw either.left;
  return either.right;
});
