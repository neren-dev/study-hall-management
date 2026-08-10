import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/app/widgets/app_drawer.dart';

final selectedScreenProvider = NotifierProvider(SelectedScreenNotifier.new);

class SelectedScreenNotifier extends Notifier<Screen> {
  @override
  Screen build() => Screen.home;

  void changeScreen(Screen screen) {
    state = screen;
  }
}
