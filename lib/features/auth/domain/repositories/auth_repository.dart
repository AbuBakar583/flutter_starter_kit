import '../entities/user_session.dart';

abstract interface class AuthRepository {
  Stream<UserSession?> watchSession();

  Future<UserSession> signInDemoUser();

  Future<void> signOut();
}
