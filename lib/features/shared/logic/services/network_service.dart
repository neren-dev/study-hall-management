import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:study_hall_management/features/shared/logic/errors/auth_failure.dart';

/// Throws an [AuthFailure] with type [AuthFailureType.network] if no internet connection is available.
/// Exposed as a provider to allow easy substitution/mocking during testing.
final networkCheckProvider = Provider<Future<void> Function()>(
  (_) => checkIfOnlineOtherwiseThrow,
);

class NetworkService {
  NetworkService._();
  static final NetworkService instance = NetworkService._();
  final _checker = InternetConnection();
  Stream<InternetStatus> get onStatusChange => _checker.onStatusChange;

  Future<bool> isOnline() async {
    return await _checker.hasInternetAccess;
  }
}

/// Designed to throw on failure; callers are expected to handle this via try-catch.
Future<void> checkIfOnlineOtherwiseThrow() async {
  final bool isOnline = await NetworkService.instance.isOnline();
  if (!isOnline) {
    throw AuthFailure(AuthFailureType.network);
  }
}
