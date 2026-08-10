class PaginationState<T> {
  PaginationState({
    List<T>? items,
    this.loading = false,
    this.loadingMore = false,
    this.hasMore = true,
    this.totalCount = 0,
  }) : items = items ?? [];

  final List<T> items;

  final bool loading;

  final bool loadingMore;

  final bool hasMore;

  final int totalCount;

  PaginationState<T> copyWith({
    List<T>? items,
    bool? loading,
    bool? loadingMore,
    bool? hasMore,
    int? totalCount,
  }) {
    return PaginationState(
      items: items ?? this.items,
      loading: loading ?? this.loading,
      loadingMore: loadingMore ?? this.loadingMore,
      hasMore: hasMore ?? this.hasMore,
      totalCount: totalCount ?? this.totalCount,
    );
  }
}
