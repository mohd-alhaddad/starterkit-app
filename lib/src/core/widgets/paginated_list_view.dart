part of 'widgets.dart';

/// Generic, paginated list view that consumes `ApiResponse<List<T>>` with
/// `PaginationMeta`. Use it whenever you have an endpoint that returns a
/// Laravel paginator.
///
/// Example:
///
///   PaginatedListView<Item>(
///     fetcher: (page) => repo.list(page: page),
///     itemBuilder: (ctx, item) => ItemTile(item: item),
///     emptyMessage: LocaleKeys.no_data.tr(),
///   );
///
/// Behavior:
///   - Pulls the first page on first build.
///   - Pull-to-refresh resets to page 1.
///   - Auto-loads the next page when the user scrolls within ~300px of the
///     bottom, until `meta.hasMore` is false.
///   - Shows a centered loader on the first page, an inline loader at the
///     bottom while paginating, and an `EmptyStateWidget`/`ErrorWidget` when
///     appropriate.
class PaginatedListView<T> extends StatefulWidget {
  const PaginatedListView({
    super.key,
    required this.fetcher,
    required this.itemBuilder,
    this.separatorBuilder,
    this.emptyMessage,
    this.padding,
    this.scrollController,
    this.physics,
    this.searchQuery,
  });

  /// Called with the 1-based page number AND the current search query (which
  /// can be null/empty). The fetcher decides how to pass it to the backend —
  /// typically `?q=...` on the list endpoint.
  final Future<ApiResponse<List<T>>> Function(int page, String? query)
      fetcher;

  /// Optional debounced search input value. When this changes the list
  /// resets to page 1 and re-fetches. The PARENT owns the debounce — wrap
  /// your search TextField with [PaginatedListSearchField] (or roll your
  /// own Timer) to keep keystrokes from spamming the API.
  final String? searchQuery;

  final Widget Function(BuildContext context, T item) itemBuilder;
  final Widget Function(BuildContext context, int index)? separatorBuilder;
  final String? emptyMessage;
  final EdgeInsetsGeometry? padding;
  final ScrollController? scrollController;
  final ScrollPhysics? physics;

  @override
  State<PaginatedListView<T>> createState() => _PaginatedListViewState<T>();
}

class _PaginatedListViewState<T> extends State<PaginatedListView<T>> {
  final List<T> _items = [];
  PaginationMeta? _meta;
  int _page = 1;
  bool _loading = false;
  bool _loadingMore = false;
  Object? _error;

  late final ScrollController _scrollController;
  bool _ownsController = false;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? ScrollController();
    _ownsController = widget.scrollController == null;
    _scrollController.addListener(_onScroll);
    _loadFirst();
  }

  @override
  void didUpdateWidget(covariant PaginatedListView<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Search-query change → reset to page 1 and re-fetch with the new term.
    if (oldWidget.searchQuery != widget.searchQuery) {
      _loadFirst();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    if (_ownsController) _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_loadingMore || _loading) return;
    if (_meta?.hasMore != true) return;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      _loadNext();
    }
  }

  Future<void> _loadFirst() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await widget.fetcher(1, widget.searchQuery);
      if (!mounted) return;
      setState(() {
        _items
          ..clear()
          ..addAll(res.data ?? const []);
        _meta = res.meta;
        _page = 1;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  Future<void> _loadNext() async {
    setState(() => _loadingMore = true);
    try {
      final next = _page + 1;
      final res = await widget.fetcher(next, widget.searchQuery);
      if (!mounted) return;
      setState(() {
        _items.addAll(res.data ?? const []);
        _meta = res.meta;
        _page = next;
        _loadingMore = false;
      });
    } catch (_) {
      if (!mounted) return;
      // Silent failure on pagination — keep already-loaded rows visible. A
      // production project might surface a retry tile at the bottom; the
      // starter keeps things simple.
      setState(() => _loadingMore = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading && _items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null && _items.isEmpty) {
      return CustomErrorWidget(
        errorMessage: _error.toString(),
        onRetry: _loadFirst,
        retryButtonLabel: LocaleKeys.retry.tr(),
      );
    }
    if (_items.isEmpty) {
      return RefreshIndicator(
        onRefresh: _loadFirst,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: 80.h),
            EmptyStateWidget(
              icon: Icons.inbox_outlined,
              title: widget.emptyMessage ?? LocaleKeys.no_data.tr(),
            ),
          ],
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: _loadFirst,
      child: ListView.separated(
        controller: _scrollController,
        padding: widget.padding,
        physics:
            widget.physics ?? const AlwaysScrollableScrollPhysics(),
        itemCount: _items.length + (_loadingMore ? 1 : 0),
        separatorBuilder: widget.separatorBuilder ??
            (_, __) => SizedBox(height: 8.h),
        itemBuilder: (context, index) {
          if (index >= _items.length) {
            return Padding(
              padding: EdgeInsetsDirectional.symmetric(vertical: 16.h),
              child: const Center(child: CircularProgressIndicator()),
            );
          }
          return widget.itemBuilder(context, _items[index]);
        },
      ),
    );
  }
}
