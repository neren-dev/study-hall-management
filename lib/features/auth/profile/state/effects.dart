import 'package:study_hall_management/features/auth/login/state/auth_config.dart';

sealed class ProfileEffect {
  const ProfileEffect();
}

class ShowAccountReauthBottomSheet extends ProfileEffect {
  final AuthContext authContext;
  ShowAccountReauthBottomSheet({required this.authContext});
}
