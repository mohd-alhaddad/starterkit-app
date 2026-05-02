class PaginatedMeta {
  const PaginatedMeta({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  factory PaginatedMeta.fromJson(Map<String, dynamic> json) => PaginatedMeta(
    currentPage: (json['current_page'] as num?)?.toInt() ?? 1,
    lastPage: (json['last_page'] as num?)?.toInt() ?? 1,
    perPage: (json['per_page'] as num?)?.toInt() ?? 0,
    total: (json['total'] as num?)?.toInt() ?? 0,
  );

  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  bool get hasMore => currentPage < lastPage;

  Map<String, dynamic> toJson() => {
    'current_page': currentPage,
    'last_page': lastPage,
    'per_page': perPage,
    'total': total,
  };
}

class PaginatedData<T> {
  const PaginatedData({required this.items, required this.meta});

  factory PaginatedData.fromJson(
    Object? json,
    T Function(Object?) fromJsonT,
  ) {
    if (json is List) {
      return PaginatedData<T>(
        items: json.map(fromJsonT).toList(),
        meta: const PaginatedMeta(
          currentPage: 1,
          lastPage: 1,
          perPage: 0,
          total: 0,
        ),
      );
    }
    if (json is Map<String, dynamic>) {
      final raw = json['data'];
      final items = raw is List ? raw.map(fromJsonT).toList() : <T>[];
      final metaRaw = json['meta'];
      final meta = metaRaw is Map<String, dynamic>
          ? PaginatedMeta.fromJson(metaRaw)
          : PaginatedMeta(
              currentPage: 1,
              lastPage: 1,
              perPage: items.length,
              total: items.length,
            );
      return PaginatedData<T>(items: items, meta: meta);
    }
    return PaginatedData<T>(
      items: const [],
      meta: const PaginatedMeta(
        currentPage: 1,
        lastPage: 1,
        perPage: 0,
        total: 0,
      ),
    );
  }

  final List<T> items;
  final PaginatedMeta meta;
}
