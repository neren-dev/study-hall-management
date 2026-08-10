import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/sized_boxes.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/visit_histories.dart';
import 'package:study_hall_management/features/shared/paginated_logs/mixin/date_filter.dart';
import 'package:study_hall_management/features/shared/paginated_logs/logic/pagination_notifier.dart';
import 'package:study_hall_management/features/shared/paginated_logs/mixin/pagination_viewport.dart';
import 'package:study_hall_management/features/shared/paginated_logs/widget/records_count_sliver.dart';
import 'package:study_hall_management/features/shared/paginated_logs/mixin/search_debounce_mixin.dart';
import 'package:study_hall_management/features/shared/paginated_logs/widget/screen_menu.dart';
import 'package:study_hall_management/features/visit_logs/model/visit_logs_filters.dart';
import 'package:study_hall_management/features/shared/paginated_logs/widget/search_field.dart';
import 'package:study_hall_management/features/visit_logs/widgets/visit_logs_filters_sliver.dart';
import 'package:study_hall_management/features/visit_logs/widgets/visit_logs_list_sliver.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';

class VisitLogsScreen extends ConsumerStatefulWidget {
  const VisitLogsScreen({super.key});

  @override
  ConsumerState<VisitLogsScreen> createState() => _VisitLogsScreenState();
}

class _VisitLogsScreenState extends ConsumerState<VisitLogsScreen>
    with
        WidgetsBindingObserver,
        PaginationViewportMixin,
        SearchDebounceMixin,
        DateFilterMixin {
  final _scrollController = ScrollController();

  StudentActionType? _actionType;

  late final PaginationNotifier<VisitLog, DateTime, VisitLogsFilters>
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

    final dao = ref.read(db).visitLogsDao;

    _pagination = PaginationNotifier(
      pageSize: 50,

      filters: const VisitLogsFilters(),

      cursorGetter: (item) => item.time,

      loadPage: ({required limit, required filters, cursor}) {
        final (from, to) = filters.dateBounds;

        return dao.getPage(
          limit: limit,
          cursor: cursor,
          search: filters.search,
          actionType: filters.actionType,
          from: from,
          to: to,
        );
      },

      loadCount: (filters) {
        final (from, to) = filters.dateBounds;

        return dao.count(
          search: filters.search,
          actionType: filters.actionType,
          from: from,
          to: to,
        );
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

  VisitLogsFilters get _filters {
    return VisitLogsFilters(
      search: searchController.text.trim(),
      actionType: _actionType,
      dateFilter: dateFilter,
      customRange: customRange,
    );
  }

  Future<void> _reload() async {
    _pagination.filters = _filters;

    await _pagination.reload();

    notifyContentChanged();
  }

  void _onActionChanged(StudentActionType? value) {
    setState(() {
      _actionType = value;
    });

    _reload();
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
            title: Text(Screen.visitLogs.title),
            actions: [
              ScreenMenu(
                onReload: _reload,
                onDelete: ref.read(db).visitLogsDao.deleteLogsOlderThan100Days,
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

                  VisitLogsFiltersSliver(
                    dateFilter: dateFilter,
                    actionType: _actionType,
                    onDateChanged: updateDateFilter,
                    onActionChanged: _onActionChanged,
                  ),

                  sliverSizedBox12Height,

                  RecordsCountSliver(count: state.totalCount),

                  VisitLogsListSliver(
                    items: state.items,
                    loadingMore: state.loadingMore,
                    onRefresh: _reload,
                    showAction: _actionType == null,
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
