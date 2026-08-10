import 'package:flutter/material.dart';

mixin PaginationViewportMixin<T extends StatefulWidget>
    on State<T>, WidgetsBindingObserver {
  ScrollController get scrollController;

  bool get loading;

  bool get loadingMore;

  bool get hasMore;

  Future<void> loadMore();

  Size _lastSize = Size.zero;

  @override
  void initState() {
    super.initState();

    scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addObserver(this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _lastSize = MediaQuery.sizeOf(context);

      checkUnderfill();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  void _onScroll() {
    if (loading) return;
    if (loadingMore) return;
    if (!hasMore) return;

    if (!scrollController.hasClients) {
      return;
    }

    if (scrollController.position.pixels >
        scrollController.position.maxScrollExtent - 500) {
      loadMore();
    }
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final size = MediaQuery.sizeOf(context);

      if (size != _lastSize) {
        _lastSize = size;

        checkUnderfill();
      }
    });
  }

  void notifyContentChanged() {
    WidgetsBinding.instance.addPostFrameCallback((_) => checkUnderfill());
  }

  Future<void> checkUnderfill() async {
    if (loadingMore) return;
    if (!hasMore) return;

    if (!scrollController.hasClients) {
      return;
    }

    if (scrollController.position.maxScrollExtent > 0) {
      return;
    }

    await loadMore();

    notifyContentChanged();
  }
}
