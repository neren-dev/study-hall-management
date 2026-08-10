import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/sized_boxes.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/shared/paginated_logs/mixin/date_filter.dart';
import 'package:study_hall_management/features/shared/paginated_logs/logic/pagination_notifier.dart';
import 'package:study_hall_management/features/shared/paginated_logs/mixin/pagination_viewport.dart';
import 'package:study_hall_management/features/shared/paginated_logs/widget/records_count_sliver.dart';
import 'package:study_hall_management/features/shared/paginated_logs/mixin/search_debounce_mixin.dart';
import 'package:study_hall_management/features/plan_purchases/model/filters.dart';
import 'package:study_hall_management/features/plan_purchases/widgets/filters_sliver.dart';
import 'package:study_hall_management/features/plan_purchases/widgets/plan_purchases_list_sliver.dart';
import 'package:study_hall_management/features/shared/paginated_logs/widget/screen_menu.dart';
import 'package:study_hall_management/features/shared/paginated_logs/widget/search_field.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';

class PlanPurchasesScreen extends ConsumerStatefulWidget {
  const PlanPurchasesScreen({super.key});

  @override
  ConsumerState<PlanPurchasesScreen> createState() =>
      _PlanPurchasesScreenState();
}

class _PlanPurchasesScreenState extends ConsumerState<PlanPurchasesScreen>
    with
        WidgetsBindingObserver,
        PaginationViewportMixin,
        SearchDebounceMixin,
        DateFilterMixin {
  final _scrollController = ScrollController();

  late final PaginationNotifier<PlanPurchase, DateTime, PlanPurchaseFilters>
  _pagination;

  @override
  ScrollController get scrollController => _scrollController;

  @override
  bool get loading => _pagination.value.loading;

  @override
  bool get loadingMore => _pagination.value.loadingMore;

  @override
  bool get hasMore => _pagination.value.hasMore;

  @override
  Future<void> loadMore() => _pagination.loadMore();

  @override
  void onDebouncedSearch() {
    _reload();
  }

  @override
  void initState() {
    super.initState();

    final dao = ref.read(db).planPurchasesDao;

    _pagination = PaginationNotifier(
      pageSize: 50,

      filters: const PlanPurchaseFilters(),

      cursorGetter: (item) => item.purchasedAt,

      loadPage: ({required limit, required filters, cursor}) {
        final (from, to) = filters.dateBounds;

        return dao.getPage(
          limit: limit,
          cursor: cursor,
          search: filters.search,
          from: from,
          to: to,
        );
      },

      loadCount: (filters) {
        final (from, to) = filters.dateBounds;

        return dao.count(search: filters.search, from: from, to: to);
      },
    );
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _pagination.reload();

      notifyContentChanged();
    });
  }

  @override
  void dispose() {
    _pagination.dispose();
    _scrollController.dispose();

    super.dispose();
  }

  PlanPurchaseFilters get _filters {
    return PlanPurchaseFilters(
      search: searchController.text.trim(),
      dateFilter: dateFilter,
      customRange: customRange,
    );
  }

  Future<void> _reload() async {
    _pagination.filters = _filters;

    await _pagination.reload();

    notifyContentChanged();
  }

  @override
  Future<void> onDateFilterChanged() {
    return _reload();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _pagination,
      builder: (_, state, _) {
        return Scaffold(
          drawer: const AppDrawer(),
          appBar: AppBar(
            // automaticallyImplyLeading: false,
            title: Text(Screen.planPurchases.title),
            actions: [
              ScreenMenu(
                onReload: _reload,
                onDelete: ref
                    .read(db)
                    .planPurchasesDao
                    .deletePurchasesOlderThan100Days,
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: RefreshIndicator(
              onRefresh: _reload,
              color: Colors.blue,
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  LogsSearchFieldSliver(
                    controller: searchController,
                    loading: state.loading,
                    onChanged: (_) => onSearchChanged(),
                    onSubmitted: (_) => _reload(),
                    onSearchPressed: _reload,
                  ),

                  sliverSizedBox12Height,

                  PlanPurchasesFiltersSliver(
                    dateFilter: dateFilter,
                    onDateChanged: updateDateFilter,
                  ),

                  sliverSizedBox12Height,

                  RecordsCountSliver(count: state.totalCount),

                  PlanPurchasesListSliver(
                    items: state.items,
                    loadingMore: state.loadingMore,
                    onRefresh: _reload,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
