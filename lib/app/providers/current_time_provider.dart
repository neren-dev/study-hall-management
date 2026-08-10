import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final currentTimeProvider = StreamProvider<DateTime>((ref) async* {
  yield DateTime.now();

  while (true) {
    final now = DateTime.now();

    final delay =
        const Duration(minutes: 1) -
        Duration(seconds: now.second, milliseconds: now.millisecond);

    await Future.delayed(delay);

    yield DateTime.now();
  }
});
