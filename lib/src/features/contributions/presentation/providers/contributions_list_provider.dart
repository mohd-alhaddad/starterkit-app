import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit/src/core/models/paginated_data.dart';
import 'package:starterkit/src/features/contributions/data/di/di.dart';
import 'package:starterkit/src/features/contributions/data/models/contribution_summary.dart';

class ContributionsFilter {
  const ContributionsFilter({this.visibility, this.mine, this.status});

  final String? visibility;
  final String? mine;
  final String? status;

  ContributionsFilter copyWith({
    String? visibility,
    String? mine,
    String? status,
    bool clearVisibility = false,
  }) {
    return ContributionsFilter(
      visibility: clearVisibility ? null : (visibility ?? this.visibility),
      mine: mine ?? this.mine,
      status: status ?? this.status,
    );
  }
}

class ContributionsFilterNotifier extends Notifier<ContributionsFilter> {
  @override
  ContributionsFilter build() => const ContributionsFilter(mine: 'all');

  void update(ContributionsFilter filter) => state = filter;
}

final contributionsFilterStateProvider =
    NotifierProvider<ContributionsFilterNotifier, ContributionsFilter>(
  ContributionsFilterNotifier.new,
);

final contributionsListProvider =
    FutureProvider.autoDispose<PaginatedData<ContributionSummary>>((ref) async {
  final filter = ref.watch(contributionsFilterStateProvider);
  final repo = ref.watch(contributionsRepositoryProvider);
  final either = await repo.list(
    visibility: filter.visibility,
    mine: filter.mine,
    status: filter.status,
  );
  if (either.isLeft) throw either.left;
  return either.right;
});
