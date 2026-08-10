import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects.dart';

class GlobalEffectNotifier extends Notifier<AppEffect?> {
  @override
  AppEffect? build() => null;

  /// Emit a new global effect.
  ///
  /// For any two or more consecutive effects,
  /// use [emitMany]
  /// that avoids the next effect from being cleared by listener after handling the previous effect.
  void emit(AppEffect effect) {
    state = effect;
  }

  /// Use this for any two or more consecutive effects,
  Future<void> emitMany(List<AppEffect> effects) async {
    for (final effect in effects) {
      emit(effect);
      await Future(() {});
    }
  }

  /// Clears the current effect after it has been handled.
  void clear() => state = null;
}

/// Provides access to the global effect notifier across the application.
final globalEffectProvider = NotifierProvider<GlobalEffectNotifier, AppEffect?>(
  GlobalEffectNotifier.new,
);
