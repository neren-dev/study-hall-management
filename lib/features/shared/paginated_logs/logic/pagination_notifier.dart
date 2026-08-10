import 'package:flutter/material.dart';
import 'package:study_hall_management/features/shared/paginated_logs/logic/pagination_state.dart';

class PaginationNotifier<T, C, F> extends ValueNotifier<PaginationState<T>> {
  PaginationNotifier({
    required this.loadPage,
    required this.loadCount,
    required this.cursorGetter,
    required this.filters,
    this.pageSize = 50,
  }) : super(PaginationState());

  final int pageSize;

  final PageLoader<T, C, F> loadPage;

  final CountLoader<F> loadCount;

  final CursorGetter<T, C> cursorGetter;

  F filters;

  int _reloadId = 0;

  Future<void> reload() async {
    final reloadId = ++_reloadId;

    value = value.copyWith(loading: true);

    try {
      final List<T> items = await loadPage(limit: pageSize, filters: filters);
      final int count = await loadCount(filters);

      if (reloadId != _reloadId) {
        return;
      }

      value = value.copyWith(
        items: items,
        totalCount: count,
        hasMore: items.length == pageSize,
      );
    } finally {
      if (reloadId == _reloadId) {
        value = value.copyWith(loading: false);
      }
    }
  }

  Future<void> loadMore() async {
    if (value.loading) return;
    if (value.loadingMore) return;
    if (!value.hasMore) return;
    if (value.items.isEmpty) return;

    value = value.copyWith(loadingMore: true);

    try {
      final data = await loadPage(
        limit: pageSize,
        filters: filters,
        cursor: cursorGetter(value.items.last),
      );

      value = value.copyWith(
        items: [...value.items, ...data],
        hasMore: data.length == pageSize,
      );
    } finally {
      value = value.copyWith(loadingMore: false);
    }
  }
}

typedef PageLoader<T, C, F> =
    Future<List<T>> Function({
      required int limit,
      required F filters,
      C? cursor,
    });

typedef CountLoader<F> = Future<int> Function(F filters);

typedef CursorGetter<T, C> = C Function(T item);
