import '../entities/user_session.dart';
import '../repositories/auth_repository.dart';

class WatchSessionUseCase {
  WatchSessionUseCase(this._repository);

  final AuthRepository _repository;

  Stream<UserSession?> call() {
    return _repository.watchSession();
  }
}
