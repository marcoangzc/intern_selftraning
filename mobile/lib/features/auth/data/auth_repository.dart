import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/session.dart';

/// Fake login. A real app would POST to an auth endpoint and get a JWT back.
/// Kept behind a repository so the UI code would not change when real auth arrives.
class AuthRepository {
  static final _employeeIdPattern = RegExp(r'^emp-\d{3}$');

  Future<Session> login({required String employeeId, required String password}) async {
    await Future<void>.delayed(const Duration(milliseconds: 300)); // pretend network call
    final id = employeeId.trim().toLowerCase();
    if (!_employeeIdPattern.hasMatch(id)) {
      throw const FormatException('Employee ID looks like emp-001');
    }
    if (password.isEmpty) {
      throw const FormatException('Password is required');
    }
    return Session(employeeId: id, displayName: 'Employee ${id.substring(4)}');
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepository());
