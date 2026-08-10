import 'dart:async';

import 'package:flutter/material.dart';

mixin SearchDebounceMixin<T extends StatefulWidget> on State<T> {
  final searchController = TextEditingController();

  Timer? _debounce;

  Duration get debounceDuration => const Duration(milliseconds: 500);

  void onDebouncedSearch();

  void onSearchChanged() {
    _debounce?.cancel();

    _debounce = Timer(debounceDuration, onDebouncedSearch);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    searchController.dispose();

    super.dispose();
  }
}
