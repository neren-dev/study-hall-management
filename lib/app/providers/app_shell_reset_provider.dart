import 'package:flutter_riverpod/flutter_riverpod.dart';

final appShellResetProvider = NotifierProvider<AppShellResetNotifier, int>(
  AppShellResetNotifier.new,
);

class AppShellResetNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void reset() {
    state++;
  }
}
