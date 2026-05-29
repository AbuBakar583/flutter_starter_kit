import '../entities/user_session.dart';
import '../repositories/auth_repository.dart';

class SignInDemoUserUseCase {
  SignInDemoUserUseCase(this._repository);

  final AuthRepository _repository;

  Future<UserSession> call() {
    return _repository.signInDemoUser();
  }
}
