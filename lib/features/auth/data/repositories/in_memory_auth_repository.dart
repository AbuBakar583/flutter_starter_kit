import 'dart:async';

import '../../domain/entities/user_session.dart';
import '../../domain/repositories/auth_repository.dart';

class InMemoryAuthRepository implements AuthRepository {
  InMemoryAuthRepository();

  final StreamController<UserSession?> _controller =
      StreamController<UserSession?>.broadcast();

  UserSession? _currentSession;

  @override
  Stream<UserSession?> watchSession() async* {
    yield _currentSession;
    yield* _controller.stream;
  }

  @override
  Future<UserSession> signInDemoUser() async {
    _currentSession = const UserSession(
      id: 'demo-user',
      name: 'Ava Product',
      email: 'ava@enterprise.dev',
      role: 'Product Lead',
    );
    _controller.add(_currentSession);
    return _currentSession!;
  }

  @override
  Future<void> signOut() async {
    _currentSession = null;
    _controller.add(null);
  }

  void dispose() {
    _controller.close();
  }
}
