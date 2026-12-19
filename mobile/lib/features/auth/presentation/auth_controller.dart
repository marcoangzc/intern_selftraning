import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/auth_repository.dart';
import '../domain/session.dart';

/// Holds the current [Session], or null when logged out.
/// Widgets `ref.watch(authControllerProvider)` to rebuild when it changes.
class AuthController extends Notifier<Session?> {
  @override
  Session? build() => null; // start logged out

  Future<void> login(String employeeId, String password) async {
    state = await ref.read(authRepositoryProvider).login(employeeId: employeeId, password: password);
  }

  void logout() => state = null;
}

final authControllerProvider = NotifierProvider<AuthController, Session?>(AuthController.new);
